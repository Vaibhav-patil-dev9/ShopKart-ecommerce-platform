package controller;

import java.io.IOException;
import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/place-order-single")
public class PlaceOrderSingleServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
    	System.out.println("place-order-single run");

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            resp.sendRedirect("user/login.jsp?msg=Login Required");
            return;
        }

        int productId = Integer.parseInt(req.getParameter("productId"));
        int qty = Integer.parseInt(req.getParameter("qty"));

        String fullname = req.getParameter("fullname");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String payment = req.getParameter("payment"); // COD / CARD / UPI
        String totalStr = req.getParameter("total");
        Double total = Double.parseDouble(totalStr);
        String cardNumber = req.getParameter("cardNumber");

        OrderDAO dao = new OrderDAO();

        boolean ok = dao.placeSingleOrderCOD(userId, productId, qty, fullname, phone, address);

        if (ok) {
            resp.sendRedirect("user/order-success.jsp");
        } else {
            resp.sendRedirect("user/buy-now.jsp?msg=Order Failed");
        }
    }
}


