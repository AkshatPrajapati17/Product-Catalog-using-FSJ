package com.furniturecatalog.controller;

import com.furniturecatalog.dao.ProductDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Handles product deletion.
 * GET /delete-product?id=X — deletes the product and redirects to listing
 */
@WebServlet("/delete-product")
public class DeleteProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if (idParam != null && !idParam.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                productDAO.deleteProduct(id);
            } catch (NumberFormatException e) {
                // Ignore invalid id, just redirect
            }
        }

        response.sendRedirect("products");
    }
}
