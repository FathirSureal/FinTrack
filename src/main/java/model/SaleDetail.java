
package model;

import java.math.BigDecimal;

public class SaleDetail {
    private final Product product;
    private final int quantity;
    private final BigDecimal salePrice;

    public SaleDetail(Product product, int quantity, BigDecimal salePrice) {
        if (quantity <= 0 || salePrice.signum() < 0) {
            throw new IllegalArgumentException("Detail pembelian tidak valid.");
        }
        this.product = product;
        this.quantity = quantity;
        this.salePrice = salePrice;
    }

    public BigDecimal getSubtotal() {
        // Harga saat checkout tetap berlaku walau harga katalog berubah.
        return salePrice.multiply(BigDecimal.valueOf(quantity));
    }

    public Product getProduct() { return product; }
    public int getQuantity() { return quantity; }
    public BigDecimal getSalePrice() { return salePrice; }
}
