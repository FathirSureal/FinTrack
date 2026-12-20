package model;

import java.math.BigDecimal;
import java.util.UUID;

// Salinan pesanan pada waktu checkout. Harga katalog boleh berubah sesudahnya.
public final class ShopPayment {
    public static final class Line {
        private String productId;
        private String name;
        private int quantity;
        private BigDecimal price;

        private Line() { } // Gson

        private Line(CartDetail detail) {
            Product p = detail.getProduct();
            productId = p.getProductId();
            name = p.getProductName();
            quantity = detail.getQuantity();
            price = p.getUnitPrice();
        }

        public String getProductId() { return productId; }
        public String getName() { return name; }
        public int getQuantity() { return quantity; }
        public BigDecimal getPrice() { return price; }
        public BigDecimal getSubtotal() { return price.multiply(BigDecimal.valueOf(quantity)); }
    }

    private final String orderId, state, snapToken, redirectUrl;
    private final int userId, accountId, cartId;
    private final BigDecimal amount;
    private final Line[] lines;
    private final long startedMs;

    public static ShopPayment fromCart(User user, int accountId, Cart cart) {
        Line[] lines = cart.getItems().stream().map(Line::new).toArray(Line[]::new);
        return new ShopPayment("FT-" + UUID.randomUUID().toString().replace("-", ""),
                user.getUserID(), accountId, cart.getCartId(), cart.calculateTotal(),
                lines, "CREATING", System.currentTimeMillis(), null, null);
    }

    public ShopPayment(String orderId, int userId, int accountId, int cartId,
                       BigDecimal amount, Line[] lines, String state, long startedMs,
                       String snapToken, String redirectUrl) {
        this.orderId = orderId;
        this.userId = userId;
        this.accountId = accountId;
        this.cartId = cartId;
        this.amount = amount;
        this.lines = lines.clone();
        this.state = state;
        this.startedMs = startedMs;
        this.snapToken = snapToken;
        this.redirectUrl = redirectUrl;
    }

    public String getOrderId() { return orderId; }
    public int getUserId() { return userId; }
    public int getAccountId() { return accountId; }
    public int getCartId() { return cartId; }
    public BigDecimal getAmount() { return amount; }
    public Line[] getLines() { return lines.clone(); }
    public String getState() { return state; }
    public long getStartedMs() { return startedMs; }
    public String getSnapToken() { return snapToken; }
    public String getRedirectUrl() { return redirectUrl; }
    public boolean isActive() {
        return "CREATING".equals(state) || "PENDING".equals(state) || "VERIFIED".equals(state);
    }
}
