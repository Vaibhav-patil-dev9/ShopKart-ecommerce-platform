package controller;

import dao.CartDAO;
import dao.ProductDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/add-to-cart")
public class AddToCartServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // login check
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/user/login.jsp?msg=Please+login");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int productId = Integer.parseInt(req.getParameter("id"));
        int qty = Integer.parseInt(req.getParameter("qty"));

        ProductDAO productDAO = new ProductDAO();
        CartDAO cartDAO = new CartDAO();

        // get total stock
        int stock = productDAO.getProductById(productId).getQuantity();
        int cartQty = cartDAO.getCartQty(userId, productId);

        if (cartQty + qty > stock) {
            resp.sendRedirect(req.getContextPath() + "/user/product-detail.jsp?id=" + productId +
                    "&msg=Out+of+Stock");
            return;
        }

        boolean ok = cartDAO.addToCart(userId, productId, qty);

        if (ok) {
            // Show popup and redirect to index.jsp
            resp.setContentType("text/html");
            resp.getWriter().println("<script type='text/javascript'>");
            resp.getWriter().println("alert('Product added to cart successfully!');");
            resp.getWriter().println("window.location='" + req.getContextPath() + "/user/index.jsp';");
            resp.getWriter().println("</script>");
        } else {
            // fallback if addToCart fails
            resp.sendRedirect(req.getContextPath() + "/user/product-detail.jsp?id=" + productId +
                    "&msg=Error+Adding");
        }
    }
}