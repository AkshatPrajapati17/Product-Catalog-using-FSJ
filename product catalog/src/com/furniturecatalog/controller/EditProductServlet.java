package com.furniturecatalog.controller;

import com.furniturecatalog.dao.ProductDAO;
import com.furniturecatalog.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;

/**
 * Handles editing an existing product.
 * GET  /edit-product?id=X — shows pre-filled edit form
 * POST /edit-product       — processes the form and updates the product
 */
@WebServlet("/edit-product")
public class EditProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("products");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            Product product = productDAO.getProductById(id);

            if (product == null) {
                response.sendRedirect("products");
                return;
            }

            request.setAttribute("product", product);
            request.getRequestDispatcher("/edit-product.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("products");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String priceStr = request.getParameter("price");
        String imageUrl = request.getParameter("imageUrl");
        String material = request.getParameter("material");
        String inStockStr = request.getParameter("inStock");

        // Basic validation
        if (idStr == null || name == null || name.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            priceStr == null || priceStr.trim().isEmpty()) {

            request.setAttribute("errorMessage", "Name, category, and price are required.");
            request.getRequestDispatcher("/edit-product.jsp").forward(request, response);
            return;
        }

        try {
            Product product = new Product();
            product.setId(Integer.parseInt(idStr.trim()));
            product.setName(name.trim());
            product.setCategory(category.trim());
            product.setDescription(description != null ? description.trim() : "");
            product.setPrice(new BigDecimal(priceStr.trim()));
            product.setImageUrl(imageUrl != null ? imageUrl.trim() : "");
            product.setMaterial(material != null ? material.trim() : "");
            product.setInStock("on".equals(inStockStr) || "true".equals(inStockStr));

            boolean success = productDAO.updateProduct(product);

            if (success) {
                response.sendRedirect("products");
            } else {
                request.setAttribute("errorMessage", "Failed to update product. Please try again.");
                request.setAttribute("product", product);
                request.getRequestDispatcher("/edit-product.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid input format.");
            request.getRequestDispatcher("/edit-product.jsp").forward(request, response);
        }
    }
}
