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
 * Handles adding a new product.
 * GET  /add-product — shows the add form
 * POST /add-product — processes the form and inserts a new product
 */
@WebServlet("/add-product")
public class AddProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/add-product.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String priceStr = request.getParameter("price");
        String imageUrl = request.getParameter("imageUrl");
        String material = request.getParameter("material");
        String inStockStr = request.getParameter("inStock");

        // Basic validation
        if (name == null || name.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            priceStr == null || priceStr.trim().isEmpty()) {

            request.setAttribute("errorMessage", "Name, category, and price are required.");
            request.getRequestDispatcher("/add-product.jsp").forward(request, response);
            return;
        }

        try {
            Product product = new Product();
            product.setName(name.trim());
            product.setCategory(category.trim());
            product.setDescription(description != null ? description.trim() : "");
            product.setPrice(new BigDecimal(priceStr.trim()));
            product.setImageUrl(imageUrl != null ? imageUrl.trim() : "");
            product.setMaterial(material != null ? material.trim() : "");
            product.setInStock("on".equals(inStockStr) || "true".equals(inStockStr));

            boolean success = productDAO.addProduct(product);

            if (success) {
                response.sendRedirect("products");
            } else {
                request.setAttribute("errorMessage", "Failed to add product. Please try again.");
                request.getRequestDispatcher("/add-product.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid price format.");
            request.getRequestDispatcher("/add-product.jsp").forward(request, response);
        }
    }
}
