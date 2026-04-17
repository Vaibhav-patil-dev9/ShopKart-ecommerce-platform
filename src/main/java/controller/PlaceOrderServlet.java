package controller;

import java.io.IOException;
import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            resp.sendRedirect("user/login.jsp?msg=Login Required");
            return;
        }

        String fullname = req.getParameter("fullname");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String payment = req.getParameter("payment"); // COD / CARD 
        String cardNumber =req.getParameter("cardNumber");
        String totalStr = req.getParameter("total");
        Double total = Double.parseDouble(totalStr);
        
        

        OrderDAO dao = new OrderDAO();

        boolean ok = dao.placeCartOrderCOD(userId, fullname, phone, address);

        if (ok) {
            resp.sendRedirect("user/order-success.jsp");
        } else {
            resp.sendRedirect("user/payment.jsp?msg=Order Failed");
        }
    }
}
