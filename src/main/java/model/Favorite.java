package model;

import java.time.LocalDateTime;

public class Favorite {
    private final User user;
    private final Product product;
    private final LocalDateTime addedAt;

    public Favorite(User user, Product product, LocalDateTime addedAt) {
        this.user = user;
        this.product = product;
        this.addedAt = addedAt;
    }

    public User getUser() { return user; }
    public Product getProduct() { return product; }
    public LocalDateTime getAddedAt() { return addedAt; }
}
