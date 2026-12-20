package model;

import java.math.BigDecimal;

public class CartDetail {
    private final Product product;
    private int quantity;

    public CartDetail(Product product, int quantity) {
        if (quantity <= 0) {
            throw new IllegalArgumentException("Jumlah harus positif.");
        }
        // Stok dapat berubah setelah barang masuk keranjang.
        this.product = product;
        this.quantity = quantity;
    }

    public void updateQuantity(int qty) {
        if (!product.isAvailable(qty)) {
            throw new IllegalArgumentException("Periksa jumlah dan stok produk.");
        }
        quantity = qty;
    }

    public BigDecimal getSubtotal() {
        return product.getUnitPrice().multiply(BigDecimal.valueOf(quantity));
    }

    public Product getProduct() { return product; }
    public int getQuantity() { return quantity; }
}
