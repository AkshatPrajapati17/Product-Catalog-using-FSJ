<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.furniturecatalog.model.Product" %>
<%
    Product product = (Product) request.getAttribute("product");
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (product == null) {
        response.sendRedirect("products");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit — <%= product.getName() %> — Furnique</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- ── Navigation ──────────────────────────────────── -->
    <nav class="navbar">
        <div class="container">
            <a href="products" class="navbar-brand">
                <div class="logo-icon">&#9670;</div>
                Furnique
            </a>
            <div class="navbar-actions">
                <a href="products" class="btn btn-secondary">
                    &#8592; Back to Catalog
                </a>
            </div>
        </div>
    </nav>

    <!-- ── Form Content ────────────────────────────────── -->
    <main class="container form-page">

        <h1 class="animate-in">Edit Product</h1>
        <p class="form-subtitle animate-in">Update the details for <strong><%= product.getName() %></strong>.</p>

        <% if (errorMessage != null) { %>
            <div class="error-message"><%= errorMessage %></div>
        <% } %>

        <div id="formError" class="error-message" style="display:none;"></div>

        <div class="form-card animate-in">
            <form action="edit-product" method="post" id="productForm">
                <!-- Hidden ID -->
                <input type="hidden" name="id" value="<%= product.getId() %>">

                <div class="form-grid">

                    <!-- Product Name -->
                    <div class="form-group">
                        <label for="name">Product Name *</label>
                        <input type="text" id="name" name="name"
                               value="<%= product.getName() %>" required>
                    </div>

                    <!-- Category -->
                    <div class="form-group">
                        <label for="category">Category *</label>
                        <select id="category" name="category" required>
                            <option value="">Select category</option>
                            <option value="Chair"   <%= "Chair".equals(product.getCategory())   ? "selected" : "" %>>Chair</option>
                            <option value="Table"   <%= "Table".equals(product.getCategory())   ? "selected" : "" %>>Table</option>
                            <option value="Sofa"    <%= "Sofa".equals(product.getCategory())    ? "selected" : "" %>>Sofa</option>
                            <option value="Bed"     <%= "Bed".equals(product.getCategory())     ? "selected" : "" %>>Bed</option>
                            <option value="Cabinet" <%= "Cabinet".equals(product.getCategory()) ? "selected" : "" %>>Cabinet</option>
                            <option value="Shelf"   <%= "Shelf".equals(product.getCategory())   ? "selected" : "" %>>Shelf</option>
                        </select>
                    </div>

                    <!-- Price -->
                    <div class="form-group">
                        <label for="price">Price ($) *</label>
                        <input type="number" id="price" name="price"
                               step="0.01" min="0"
                               value="<%= product.getPrice() %>" required>
                    </div>

                    <!-- Material -->
                    <div class="form-group">
                        <label for="material">Material</label>
                        <select id="material" name="material">
                            <option value="">Select material</option>
                            <option value="Wood"    <%= "Wood".equals(product.getMaterial())    ? "selected" : "" %>>Wood</option>
                            <option value="Metal"   <%= "Metal".equals(product.getMaterial())   ? "selected" : "" %>>Metal</option>
                            <option value="Fabric"  <%= "Fabric".equals(product.getMaterial())  ? "selected" : "" %>>Fabric</option>
                            <option value="Leather" <%= "Leather".equals(product.getMaterial()) ? "selected" : "" %>>Leather</option>
                            <option value="Glass"   <%= "Glass".equals(product.getMaterial())   ? "selected" : "" %>>Glass</option>
                            <option value="Marble"  <%= "Marble".equals(product.getMaterial())  ? "selected" : "" %>>Marble</option>
                        </select>
                    </div>

                    <!-- Image URL -->
                    <div class="form-group full-width">
                        <label for="imageUrl">Image URL</label>
                        <input type="url" id="imageUrl" name="imageUrl"
                               value="<%= product.getImageUrl() != null ? product.getImageUrl() : "" %>">
                    </div>

                    <!-- Description -->
                    <div class="form-group full-width">
                        <label for="description">Description</label>
                        <textarea id="description" name="description"><%= product.getDescription() != null ? product.getDescription() : "" %></textarea>
                    </div>

                    <!-- In Stock Toggle -->
                    <div class="form-check">
                        <input type="checkbox" id="inStock" name="inStock"
                               <%= product.isInStock() ? "checked" : "" %>>
                        <label for="inStock">In Stock</label>
                    </div>

                    <!-- Actions -->
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">&#10003; Save Changes</button>
                        <a href="products" class="btn btn-secondary">Cancel</a>
                    </div>

                </div>
            </form>
        </div>
    </main>

    <!-- ── Footer ──────────────────────────────────────── -->
    <footer class="footer">
        <div class="container">
            &copy; 2026 Furnique. Premium Furniture Catalog.
        </div>
    </footer>

    <script src="js/app.js"></script>
</body>
</html>
