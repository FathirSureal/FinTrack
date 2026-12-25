package model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public final class OrderHistoryItem {

    private final String orderId;
    private final String paymentState;
    private final LocalDateTime createdAt;
    private final BigDecimal total;
    private final ShopPayment.Line[] lines;
    private final Sale sale;

    // Pesanan dari tabel shop_payments
    public OrderHistoryItem(String orderId, String paymentState,
                            LocalDateTime createdAt, BigDecimal total,
                            ShopPayment.Line[] lines, Sale sale) {

        this.orderId = orderId;
        this.paymentState = paymentState;
        this.createdAt = createdAt;
        this.total = total;
        this.lines = lines == null
                ? new ShopPayment.Line[0]
                : lines.clone();

        this.sale = sale;
    }

    // Penjualan lama tanpa catatan pembayaran terkait
    public OrderHistoryItem(Sale sale) {
        this(null, null, sale.getSaleDate(),
                sale.getTotal(), null, sale);
    }

    public String getOrderId() {
        return orderId;
    }

    public String getPaymentState() {
        return paymentState;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public BigDecimal getTotal() {
        return total;
    }

    public ShopPayment.Line[] getLines() {
        return lines.clone();
    }

    public Sale getSale() {
        return sale;
    }

    public boolean isPending() {
        return "PENDING".equals(paymentState);
    }

    public String getShippingStatus() {
        return sale == null ? null : sale.getShippingStatus();
    }

    public String getTrackingNumber() {
        return sale == null ? null : sale.getTrackingNumber();
    }
}