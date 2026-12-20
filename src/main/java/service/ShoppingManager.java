package service;

import dao.ShopDAO;
import model.*;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.*;

// Buat satu manager per permintaan. Data permanen tetap berada di MySQL.
public class ShoppingManager {
    private final ShopDAO dao;
    private final int ownerId;
    private final Map<String, Product> byId;
    private final List<Product> products;
    private final Map<Integer, Cart> carts = new HashMap<>();
    private final List<Favorite> favorites;
    private List<Sale> sales;

    public ShoppingManager(ShopDAO dao, User user) throws SQLException {
        this.dao = dao;
        ownerId = user.getUserID();
        byId = dao.loadProducts();
        products = new ArrayList<>(byId.values());
        carts.put(ownerId, dao.loadCart(user, byId));
        favorites = dao.loadFavorites(user, byId);
    }

    private void checkUser(User user) {
        if (user == null || user.getUserID() != ownerId) {
            throw new IllegalArgumentException("Akun tidak sesuai sesi.");
        }
    }

    public List<Product> getProducts() {
        return Collections.unmodifiableList(products);
    }

    public Product getProduct(String id) {
        Product product = byId.get(id);
        if (product == null) {
            throw new IllegalArgumentException("Produk tidak ditemukan.");
        }
        return product;
    }

    public Cart getCart(User user) {
        checkUser(user);
        return carts.get(ownerId);
    }

    public void addToCart(User user, Product product, int qty) throws SQLException {
        Cart cart = getCart(user);
        Product p = getProduct(product.getProductId());
        if (!p.isAvailable(qty)) {
            throw new IllegalArgumentException("Jumlah harus positif dan tidak melebihi stok.");
        }
        if (cart.getCartId() == 0) {
            cart = dao.createCart(user);
            carts.put(ownerId, cart);
        }
        cart.addItem(p, qty);
        dao.saveItem(cart, cart.find(p));
    }

    public void changeQuantity(User user, Product p, int qty) throws SQLException {
        Cart cart = getCart(user);
        CartDetail item = cart.find(p);
        if (item == null) {
            throw new IllegalArgumentException("Barang tidak ada di keranjang.");
        }
        item.updateQuantity(qty);
        dao.saveItem(cart, item);
    }

    public void removeFromCart(User user, Product p) throws SQLException {
        Cart cart = getCart(user);
        dao.removeItem(cart, p);
        cart.removeItem(p);
    }

    public Map<String, Boolean> getFavoriteIds() {
        Map<String, Boolean> ids = new HashMap<>();
        for (Favorite item : favorites) {
            ids.put(item.getProduct().getProductId(), true);
        }
        return ids;
    }

    public void addFavorite(User user, Product product) throws SQLException {
        checkUser(user);
        Product p = getProduct(product.getProductId());
        if (!getFavoriteIds().containsKey(p.getProductId())) {
            dao.addFavorite(user, p);
            favorites.add(new Favorite(user, p, LocalDateTime.now()));
        }
    }

    public void removeFavorite(User user, Product product) throws SQLException {
        checkUser(user);
        dao.removeFavorite(user, product);
        favorites.removeIf(f -> f.getProduct().getProductId().equals(product.getProductId()));
    }

    // Bandingkan isi keranjang yang dilihat pengguna dengan isi terbaru.
    // Harga transaksi tetap selalu dibaca dari database.
    public String reviewKey(User user) {
        StringBuilder key = new StringBuilder();
        for (CartDetail row : getCart(user).getItems()) {
            Product p = row.getProduct();
            key.append(p.getProductId().length()).append(':').append(p.getProductId())
               .append(':').append(row.getQuantity()).append(':')
               .append(p.getUnitPrice().toPlainString()).append('|');
        }
        return key.toString();
    }

    public ShopPayment preparePayment(User user, int accountId, String review) throws SQLException {
        Cart cart = getCart(user);
        if (dao.activePayment(user) != null) {
            throw new IllegalArgumentException("Selesaikan pembayaran sebelumnya di Cart.");
        }
        if (cart.getItems().isEmpty() || !reviewKey(user).equals(review)) {
            throw new IllegalArgumentException("Keranjang atau harga berubah. Cek total terbaru.");
        }
        for (CartDetail item : cart.getItems()) {
            if (!item.getProduct().isAvailable(item.getQuantity())) {
                throw new IllegalArgumentException("Stok tidak cukup. Periksa jumlah barang.");
            }
        }
        BigDecimal total = cart.calculateTotal();
        if (total.signum() <= 0 || total.stripTrailingZeros().scale() > 0
                || total.precision() - total.scale() > 16) {
            throw new IllegalArgumentException("Total Sandbox harus positif dan berupa rupiah bulat (maksimal 16 digit).");
        }
        dao.validatePayment(user, accountId, total);
        ShopPayment payment = ShopPayment.fromCart(user, accountId, cart);
        dao.insertPayment(payment);
        return payment;
    }

    // Dipanggil hanya oleh PaymentService setelah membaca status VERIFIED dari database.
    void recordPaidOrder(User user, ShopPayment payment) throws SQLException {
        Cart cart = getCart(user);
        ShopPayment.Line[] lines = payment.getLines();
        if (payment.getUserId() != ownerId || !"VERIFIED".equals(payment.getState())
                || cart.getCartId() != payment.getCartId() || cart.getItems().size() != lines.length) {
            throw new IllegalArgumentException("Periksa pesanan dan keranjang di database.");
        }
        for (ShopPayment.Line line : lines) {
            Product p = getProduct(line.getProductId());
            CartDetail inCart = cart.find(p);
            if (inCart == null || inCart.getQuantity() != line.getQuantity()) {
                throw new IllegalArgumentException("Isi keranjang berbeda dari pesanan yang dibayar.");
            }
            if (!p.isAvailable(line.getQuantity())) {
                throw new IllegalArgumentException("Stok " + line.getName() + " belum cukup.");
            }
        }
        dao.debitWallet(user, payment.getAccountId(), payment.getAmount());
        Sale sale = dao.createSale(user, payment.getAmount());
        for (ShopPayment.Line line : lines) {
            Product p = getProduct(line.getProductId());
            p.decreaseStock(line.getQuantity());
            SaleDetail detail = new SaleDetail(p, line.getQuantity(), line.getPrice());
            dao.saveSaleDetail(sale, detail);
            sale.addDetail(detail);
        }
        if (sale.getTotal().compareTo(payment.getAmount()) != 0) {
            throw new SQLException("Total detail dan nominal pembayaran tidak sama.");
        }
        dao.recordShoppingExpense(sale, payment.getAccountId(), payment.getOrderId());
        dao.clearCart(cart);
        dao.finishPayment(payment, sale);
        cart.clear();
        sales = null;
    }

    public List<Sale> getPurchaseHistory(User user) throws SQLException {
        checkUser(user);
        if (sales == null) {
            sales = dao.loadHistory(user, byId);
        }
        return Collections.unmodifiableList(sales);
    }
}
