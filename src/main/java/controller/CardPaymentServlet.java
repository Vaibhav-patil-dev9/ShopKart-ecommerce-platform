package controller;

import dao.OrderDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Product;

import java.io.IOException;

@WebServlet("/card-payment")
public class CardPaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            resp.sendRedirect("user/login.jsp");
            return;
        }

        // ---------- COMMON DATA ----------
        String fullname = req.getParameter("fullname");
        String phone    = req.getParameter("phone");
        String address  = req.getParameter("address");

        String cart = req.getParameter("cart"); // "true" OR null
        String productIdStr = req.getParameter("productId");
        String qtyStr       = req.getParameter("qty");

        // ---------- CARD DATA ----------
        String cardNumber = req.getParameter("cardNumber");
        String holderName = req.getParameter("holderName");
        String expMonth   = req.getParameter("expMonth");
        String expYear    = req.getParameter("expYear");
        String cvv        = req.getParameter("cvv");
        
        System.out.println("card-payment servlet run");
        OrderDAO orderDao = new OrderDAO();
        boolean success=false;
        System.out.println("success:"+success);
        System.out.println("cart:" + cart);
        
       
        
//        if(cart == true) {
//        	success = orderDao.placeSingleOrderCARD(userId, productId, qty, fullname, phone, address, cardNumber, holderName, expMonth, expYear, cvv);
//        }

        try {

            // 🛒 CART ORDER WITH CARD
            if (cart.equals("true")) {
                success = orderDao.placeCartOrderCARD(
                        userId,
                        fullname,
                        phone,
                        address,
                        cardNumber,
                        holderName,
                        expMonth,
                        expYear,
                        cvv
                );
            }
            // 📦 SINGLE PRODUCT ORDER WITH CARD
            else {
                if (productIdStr == null || qtyStr == null) {
                    resp.sendRedirect("user/payment.jsp?msg=Invalid product data");
                    return;
                }

                int productId = Integer.parseInt(productIdStr);
                int qty = Integer.parseInt(qtyStr);

                success = orderDao.placeSingleOrderCARD(
                        userId,
                        productId,
                        qty,
                        fullname,
                        phone,
                        address,
                        cardNumber,
                        holderName,
                        expMonth,
                        expYear,
                        cvv
                );
            }

            // ---------- RESULT ----------
            if (success) {
                resp.sendRedirect("user/order-success.jsp");
            } else {
                resp.sendRedirect(
                    "user/card-payment.jsp?msg=Payment failed or insufficient balance"
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("user/payment.jsp?msg=Something went wrong");
        }
    }
}
