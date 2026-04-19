<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.furniturecatalog.model.Product" %>
<%@ page import="java.text.DecimalFormat" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    String searchKeyword = (String) request.getAttribute("searchKeyword");
    String errorMessage = (String) request.getAttribute("errorMessage");
    DecimalFormat df = new DecimalFormat("#,##0.00");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Browse our premium collection of handcrafted furniture. Chairs, tables, sofas, beds, cabinets and shelves.">
    <title>Decornest — Premium Furniture Catalog</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- ── Navigation ──────────────────────────────────── -->
    <nav class="navbar">
        <div class="container">
            <a href="products" class="navbar-brand">
                <div class="logo-icon">&#9670;</div>
                Decornest
            </a>
            <div class="navbar-actions">
                <a href="add-product" class="btn btn-primary" id="addProductBtn">
                    &#43; Add Product
                </a>
            </div>
        </div>
    </nav>

    <!-- ── Hero Section ────────────────────────────────── -->
    <section class="hero">
        <div class="container">
            <h1 class="animate-in">Curated Furniture Collection</h1>
            <p class="animate-in">Discover timeless pieces crafted with precision and designed for modern living.</p>
        </div>
    </section>

    <!-- ── Main Content ────────────────────────────────── -->
    <main class="container">

        <% if (errorMessage != null) { %>
            <div class="error-message"><%= errorMessage %></div>
        <% } %>

        <!-- Toolbar: Search + Category Tabs -->
        <div class="toolbar animate-in">
            <form action="products" method="get" class="search-box" id="searchForm">
                <span class="search-icon">&#128269;</span>
                <input type="text"
                       name="search"
                       id="searchInput"
                       placeholder="Search furniture..."
                       value="<%= searchKeyword != null ? searchKeyword : "" %>"
                       autocomplete="off">
            </form>

            <div class="category-tabs">
                <button class="category-tab active" data-category="all" type="button">All</button>
                <button class="category-tab" data-category="Chair" type="button">Chairs</button>
                <button class="category-tab" data-category="Table" type="button">Tables</button>
                <button class="category-tab" data-category="Sofa" type="button">Sofas</button>
                <button class="category-tab" data-category="Bed" type="button">Beds</button>
                <button class="category-tab" data-category="Cabinet" type="button">Cabinets</button>
                <button class="category-tab" data-category="Shelf" type="button">Shelves</button>
            </div>
        </div>

        <!-- Product Grid -->
        <div class="product-grid" id="productGrid">
            <% if (products != null && !products.isEmpty()) {
                for (Product p : products) { %>
                    <div class="product-card" data-category="<%= p.getCategory() %>">
                        <a href="product?id=<%= p.getId() %>" class="card-image">
                            <img src="<%= p.getImageUrl() != null && !p.getImageUrl().isEmpty()
                                    ? p.getImageUrl()
                                    : "https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=600" %>"
                                 alt="<%= p.getName() %>"
                                 loading="lazy">
                            <span class="stock-badge <%= p.isInStock() ? "in-stock" : "out-of-stock" %>">
                                <span class="dot"></span>
                                <%= p.isInStock() ? "In Stock" : "Sold Out" %>
                            </span>
                        </a>
                        <div class="card-body">
                            <span class="card-category"><%= p.getCategory() %></span>
                            <h3 class="card-title"><%= p.getName() %></h3>
                            <p class="card-desc"><%= p.getDescription() != null ? p.getDescription() : "" %></p>
                            <div class="card-footer">
                                <div class="card-price">
                                    ₹<%= df.format(p.getPrice()) %>
                                </div>
                                <div class="card-actions">
                                    <a href="product?id=<%= p.getId() %>" class="action-btn" title="View Details">&#128065;</a>
                                    <a href="edit-product?id=<%= p.getId() %>" class="action-btn" title="Edit">&#9998;</a>
                                    <button class="action-btn delete-btn delete-trigger"
                                            data-href="delete-product?id=<%= p.getId() %>"
                                            title="Delete">&#128465;</button>
                                </div>
                            </div>
                        </div>
                    </div>
            <%  }
            } else { %>
                <div class="empty-state">
                    <div class="empty-icon">&#128722;</div>
                    <h3>No products found</h3>
                    <p>
                        <% if (searchKeyword != null) { %>
                            No results for "<%= searchKeyword %>". Try a different search term.
                        <% } else { %>
                            Your catalog is empty. Add your first product to get started.
                        <% } %>
                    </p>
                </div>
            <% } %>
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
            &copy; 2026 Decornest. Premium Furniture Catalog.
        </div>
    </footer>

    <script src="js/app.js"></script>
</body>
</html>
