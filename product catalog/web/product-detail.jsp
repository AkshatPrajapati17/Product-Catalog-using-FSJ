<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.furniturecatalog.model.Product" %>
<%@ page import="java.text.DecimalFormat" %>
<%
    Product product = (Product) request.getAttribute("product");
    DecimalFormat df = new DecimalFormat("#,##0.00");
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
    <meta name="description" content="<%= product.getName() %> — <%= product.getDescription() != null ? product.getDescription().substring(0, Math.min(product.getDescription().length(), 155)) : "" %>">
    <title><%= product.getName() %> — Furnique</title>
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
                <a href="add-product" class="btn btn-primary" id="addProductBtn">
                    &#43; Add Product
                </a>
            </div>
        </div>
    </nav>

    <!-- ── Detail Content ──────────────────────────────── -->
    <main class="container detail-page">

        <a href="products" class="detail-back animate-in">
            &#8592; Back to Catalog
        </a>

        <div class="detail-grid">
            <!-- Image -->
            <div class="detail-image-wrap animate-in">
                <img src="<%= product.getImageUrl() != null && !product.getImageUrl().isEmpty()
                        ? product.getImageUrl()
                        : "https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=600" %>"
                     alt="<%= product.getName() %>">
            </div>

            <!-- Info -->
            <div class="detail-info">
                <span class="detail-category animate-in"><%= product.getCategory() %></span>
                <h1 class="detail-title animate-in"><%= product.getName() %></h1>
                <div class="detail-price animate-in">₹<%= df.format(product.getPrice()) %></div>

                <div class="detail-meta animate-in">
                    <div class="detail-meta-item">
                        <div class="meta-label">Material</div>
                        <div class="meta-value"><%= product.getMaterial() != null ? product.getMaterial() : "—" %></div>
                    </div>
                    <div class="detail-meta-item">
                        <div class="meta-label">Availability</div>
                        <div class="meta-value">
                            <span class="stock-badge <%= product.isInStock() ? "in-stock" : "out-of-stock" %>">
                                <span class="dot"></span>
                                <%= product.isInStock() ? "In Stock" : "Sold Out" %>
                            </span>
                        </div>
                    </div>
                    <div class="detail-meta-item">
                        <div class="meta-label">Category</div>
                        <div class="meta-value"><%= product.getCategory() %></div>
                    </div>
                </div>

                <p class="detail-description animate-in">
                    <%= product.getDescription() != null ? product.getDescription() : "No description available." %>
                </p>

                <div class="detail-actions animate-in">
                    <a href="edit-product?id=<%= product.getId() %>" class="btn btn-primary">
                        &#9998; Edit Product
                    </a>
                    <a href="delete-product?id=<%= product.getId() %>"
                       class="btn btn-danger delete-trigger"
                       data-href="delete-product?id=<%= product.getId() %>"
                       onclick="return false;">
                        &#128465; Delete
                    </a>
                </div>
            </div>
        </div>
    </main>

    <!-- ── Delete Confirmation Modal ───────────────────── -->
    <div class="modal-overlay" id="deleteModal">
        <div class="modal">
            <h3>Delete Product?</h3>
            <p>This action cannot be undone. The product will be permanently removed from your catalog.</p>
            <div class="modal-actions">
                <button class="btn btn-secondary" id="cancelDelete">Cancel</button>
                <button class="btn btn-danger" id="confirmDelete">Delete</button>
            </div>
        </div>
    </div>

    <!-- ── Footer ──────────────────────────────────────── -->
    <footer class="footer">
        <div class="container">
            &copy; 2026 Furnique. Premium Furniture Catalog.
        </div>
    </footer>

    <script src="js/app.js"></script>
</body>
</html>
