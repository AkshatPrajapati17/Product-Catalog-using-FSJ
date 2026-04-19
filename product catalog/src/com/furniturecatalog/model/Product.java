package com.furniturecatalog.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

/**
 * Product POJO representing a furniture item in the catalog.
 */
public class Product {

    private int id;
    private String name;
    private String category;
    private String description;
    private BigDecimal price;
    private String imageUrl;
    private String material;
    private boolean inStock;
    private Timestamp createdAt;

    // ── Constructors ─────────────────────────────────────────

    public Product() {
    }

    public Product(String name, String category, String description,
                   BigDecimal price, String imageUrl, String material, boolean inStock) {
        this.name = name;
        this.category = category;
        this.description = description;
        this.price = price;
        this.imageUrl = imageUrl;
        this.material = material;
        this.inStock = inStock;
    }

    public Product(int id, String name, String category, String description,
                   BigDecimal price, String imageUrl, String material,
                   boolean inStock, Timestamp createdAt) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.description = description;
        this.price = price;
        this.imageUrl = imageUrl;
        this.material = material;
        this.inStock = inStock;
        this.createdAt = createdAt;
    }

    // ── Getters & Setters ────────────────────────────────────

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getMaterial() {
        return material;
    }

    public void setMaterial(String material) {
        this.material = material;
    }

    public boolean isInStock() {
        return inStock;
    }

    public void setInStock(boolean inStock) {
        this.inStock = inStock;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    @Override
    public String toString() {
        return "Product{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", category='" + category + '\'' +
                ", price=" + price +
                ", material='" + material + '\'' +
                ", inStock=" + inStock +
                '}';
    }
}
