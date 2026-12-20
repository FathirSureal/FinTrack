package model;

import java.math.BigDecimal;

public class Product {
    private final String productId;
    private final String productName;
    private final String unit;
    private final BigDecimal unitPrice;
    private final int minStock;
    private int stock;
    private final Bank bank;

    public Product(String productId, String productName, String unit,
                   BigDecimal unitPrice, int minStock, int stock, Bank bank) {
        this.productId = productId;
        this.productName = productName;
        this.unit = unit;
        this.unitPrice = unitPrice;
        this.minStock = minStock;
        this.stock = stock;
        this.bank = bank;
        bank.register(this);
    }

    public boolean isAvailable(int qty) {
        return qty > 0 && qty <= stock;
    }

    public void decreaseStock(int qty) {
        if (!isAvailable(qty)) {
            throw new IllegalArgumentException("Stok produk tidak cukup.");
        }
        stock -= qty;
    }

    public String getProductId() { return productId; }
    public String getProductName() { return productName; }
    public String getUnit() { return unit; }
    public BigDecimal getUnitPrice() { return unitPrice; }
    public int getMinStock() { return minStock; }
    public int getStock() { return stock; }
    public Bank getBank() { return bank; }
}
