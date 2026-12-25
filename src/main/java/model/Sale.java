package model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

public class Sale {
    private final int saleId;
    private final User user;
    private final LocalDateTime saleDate;
    private BigDecimal total = BigDecimal.ZERO;
    private final List<SaleDetail> details = new ArrayList<>();
    private final String shippingStatus;


    public Sale(int saleId, User user, LocalDateTime saleDate) {
    this(saleId, user, saleDate, null);
}

public Sale(int saleId, User user, LocalDateTime saleDate,
            String shippingStatus) {
    this.saleId = saleId;
    this.user = user;
    this.saleDate = saleDate;
    this.shippingStatus = shippingStatus;
}

// Mengambil status pengiriman dari database
public String getShippingStatus() {
    return shippingStatus;
}

// Mengecek apakah pesanan sedang dikirim
public boolean isShipped() {
    return "SHIPPED".equals(shippingStatus);
}

// Mengecek apakah pesanan sudah selesai
public boolean isCompleted() {
    return "COMPLETED".equals(shippingStatus);
}

// Membuat nomor resi otomatis
public String getTrackingNumber() {
    if (!isShipped() && !isCompleted()) {
        return null;
    }

    return String.format(Locale.ROOT, "SIM-FT-%06d", saleId);
}

    public void addDetail(SaleDetail detail) {
        details.add(detail);
        total = total.add(detail.getSubtotal());
    }

    public BigDecimal calculateTotal() { return total; }
    public int getSaleId() { return saleId; }
    public User getUser() { return user; }
    public LocalDateTime getSaleDate() { return saleDate; }
    public BigDecimal getTotal() { return calculateTotal(); }
    public List<SaleDetail> getDetails() {
        return Collections.unmodifiableList(details);
    }
}
