package model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class Cart {
    private final int cartId;
    private final User user;
    private final LocalDateTime createdAt;
    private final List<CartDetail> items;

    public Cart(int cartId, User user, LocalDateTime createdAt, List<CartDetail> items) {
        this.cartId = cartId;
        this.user = user;
        this.createdAt = createdAt;
        this.items = new ArrayList<>(items);
    }

    public CartDetail find(Product product) {
        for (CartDetail item : items) {
            if (item.getProduct().getProductId().equals(product.getProductId())) {
                return item;
            }
        }
        return null;
    }

    public void addItem(Product product, int qty) {
        CartDetail old = find(product);
        int current = old == null ? 0 : old.getQuantity();
        if (qty <= 0 || qty > product.getStock() - current) {
            throw new IllegalArgumentException("Jumlah di keranjang melebihi stok.");
        }
        if (old == null) {
            items.add(new CartDetail(product, qty));
        } else {
            old.updateQuantity(current + qty);
        }
    }

    public void removeItem(Product product) {
        items.remove(find(product));
    }

    public BigDecimal calculateTotal() {
        BigDecimal total = BigDecimal.ZERO;
        for (CartDetail item : items) {
            total = total.add(item.getSubtotal());
        }
        return total;
    }

    public long getCount() {
        long count = 0;
        for (CartDetail item : items) {
            count += item.getQuantity();
        }
        return count;
    }

    public void clear() { items.clear(); }
    public int getCartId() { return cartId; }
    public User getUser() { return user; }
    public LocalDateTime getCreatedAt() { return createdAt; }
    public List<CartDetail> getItems() { return Collections.unmodifiableList(items); }
    public BigDecimal getTotal() { return calculateTotal(); }
}
