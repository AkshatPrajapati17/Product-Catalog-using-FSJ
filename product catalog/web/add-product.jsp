<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Product — Furnique</title>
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

        <h1 class="animate-in">Add New Product</h1>
        <p class="form-subtitle animate-in">Fill in the details to add a new furniture piece to your catalog.</p>

        <% if (errorMessage != null) { %>
            <div class="error-message"><%= errorMessage %></div>
        <% } %>

        <div id="formError" class="error-message" style="display:none;"></div>

        <div class="form-card animate-in">
            <form action="add-product" method="post" id="productForm">
                <div class="form-grid">

                    <!-- Product Name -->
                    <div class="form-group">
                        <label for="name">Product Name *</label>
                        <input type="text" id="name" name="name"
                               placeholder="e.g. Velvet Lounge Chair" required>
                    </div>

                    <!-- Category -->
                    <div class="form-group">
                        <label for="category">Category *</label>
                        <select id="category" name="category" required>
                            <option value="">Select category</option>
                            <option value="Chair">Chair</option>
                            <option value="Table">Table</option>
                            <option value="Sofa">Sofa</option>
                            <option value="Bed">Bed</option>
                            <option value="Cabinet">Cabinet</option>
                            <option value="Shelf">Shelf</option>
                        </select>
                    </div>

                    <!-- Price -->
                    <div class="form-group">
                        <label for="price">Price ($) *</label>
                        <input type="number" id="price" name="price"
                               step="0.01" min="0"
                               placeholder="e.g. 349.99" required>
                    </div>

                    <!-- Material -->
                    <div class="form-group">
                        <label for="material">Material</label>
                        <select id="material" name="material">
                            <option value="">Select material</option>
                            <option value="Wood">Wood</option>
                            <option value="Metal">Metal</option>
                            <option value="Fabric">Fabric</option>
                            <option value="Leather">Leather</option>
                            <option value="Glass">Glass</option>
                            <option value="Marble">Marble</option>
                        </select>
                    </div>

                    <!-- Image URL -->
                    <div class="form-group full-width">
                        <label for="imageUrl">Image URL</label>
                        <input type="url" id="imageUrl" name="imageUrl"
                               placeholder="https://images.unsplash.com/...">
                    </div>

                    <!-- Description -->
                    <div class="form-group full-width">
                        <label for="description">Description</label>
                        <textarea id="description" name="description"
                                  placeholder="Describe the product features, dimensions, and style..."></textarea>
                    </div>

                    <!-- In Stock Toggle -->
                    <div class="form-check">
                        <input type="checkbox" id="inStock" name="inStock" checked>
                        <label for="inStock">In Stock</label>
                    </div>

                    <!-- Actions -->
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">&#43; Add Product</button>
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
