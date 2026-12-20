package model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class Sale {
    private final int saleId;
    private final User user;
    private final LocalDateTime saleDate;
    private BigDecimal total = BigDecimal.ZERO;
    private final List<SaleDetail> details = new ArrayList<>();

    public Sale(int saleId, User user, LocalDateTime saleDate) {
        this.saleId = saleId;
        this.user = user;
        this.saleDate = saleDate;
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
