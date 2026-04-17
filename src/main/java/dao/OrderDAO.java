package dao;

import java.sql.*;
import java.util.*;


import model.Order;
import model.OrderItem;
import util.DBConnection;

public class OrderDAO {

    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = """
            select o.id, u.name as user_name, o.total_amount, o.status, o.order_date,
            (select count(*) from order_items where order_id = o.id) as item_count
            from orders o join users u on o.user_id = u.id
            order by o.id desc
        """;

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()) {

            while(rs.next()){
                Order ord = new Order();
                ord.setId(rs.getInt("id"));
                ord.setUserName(rs.getString("user_name"));
                ord.setTotalAmount(rs.getDouble("total_amount"));
                ord.setStatus(rs.getString("status"));
                ord.setOrderDate(rs.getTimestamp("order_date"));
                ord.setItemCount(rs.getInt("item_count"));
                list.add(ord);
            }

        } catch(Exception e) { e.printStackTrace(); }

        return list;
    }



    public boolean updateStatus(int id, String status) {
        String sql = "update orders set status=? where id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public int getOrderCount() {
        int count = 0;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("select count(*) from orders");
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) count = rs.getInt(1);

        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }
    public List<Integer> getOrdersByMonth() {
        List<Integer> list = new ArrayList<>();
        String sql = "select month(order_date) as m, count(*) as total "
                   + "from orders group by month(order_date) order by m";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) list.add(rs.getInt("total"));

        } catch (Exception e) { e.printStackTrace(); }

        return list;
    }

    public int getPendingCount() {
        return getStatusCount("Pending");
    }

    public int getDeliveredCount() {
        return getStatusCount("Delivered");
    }

    public int getCancelledCount() {
        return getStatusCount("Cancelled");
    }

    private int getStatusCount(String status) {
        int count = 0;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("select count(*) from orders where status=?")) {
            
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
            	count = rs.getInt(1);
            }

        } catch (Exception e) {
        	e.printStackTrace(); 
        }
        return count;
    }
 // Count Pending Orders
    public int getPendingOrders() {
        int count = 0;
        String sql = "select count(*) from orders where status='Pending'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) {
        	e.printStackTrace(); 
        }
        return count;
    }

    // Count Delivered Orders
    public int getDeliveredOrders() {
        int count = 0;
        String sql = "select count(*) from orders where status='Delivered'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
            	count = rs.getInt(1);
            }

        } catch (Exception e) { 
        	e.printStackTrace(); 
        }
        return count;
    }


    // Count Cancelled Orders
    public int getCancelledOrders() {
        int count = 0;
        String sql = "select count(*) from orders where status='Cancelled'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) { 
        	e.printStackTrace();
        }
        return count;
    }



   

    public boolean deleteOrder(int orderId) {

        String deleteItems = "delete from order_items where order_id=?";
        String deleteOrder = "delete from orders where id=?";

        try (Connection con = DBConnection.getConnection()) {

            // delete order items first
            PreparedStatement ps1 = con.prepareStatement(deleteItems);
            ps1.setInt(1, orderId);
            ps1.executeUpdate();

            // delete order
            PreparedStatement ps2 = con.prepareStatement(deleteOrder);
            ps2.setInt(1, orderId);

            return ps2.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Order> getOrdersByUser(int userId) {

        List<Order> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "select * from orders where user_id=? ORDER BY order_date DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setStatus(rs.getString("status"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                o.setFullname(rs.getString("fullname"));
                o.setPhone(rs.getString("phone"));
                o.setAddress(rs.getString("address"));
                o.setPaymentMethod(rs.getString("payment_method"));

                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    
    

    // single order with card
    
    public boolean placeSingleOrderCARD(int userId,int productId,int qty,String fullname, String phone,
            String address,String cardNumber,String holderName,String expMonth,String expYear,String cvv)
    {
    	System.out.println("placeSignleOrderCard run");
        Connection con = null;
        PreparedStatement psProduct = null;
        PreparedStatement psOrder = null;
        PreparedStatement psItem = null;
        PreparedStatement psStock = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();
            System.out.println("connection get from the DBConnection");
            con.setAutoCommit(false);

            // get product  price
            psProduct = con.prepareStatement("select price from products where id=?");
            psProduct.setInt(1, productId);
            rs = psProduct.executeQuery();

            if (!rs.next()) {
                con.rollback();
                return false;
            }

            double price = rs.getDouble("price");
            double totalAmount = price * qty;
            
            System.out.println("totalAmount :"+ totalAmount);
            // verify and deduct money
            CardDAO cardDao = new CardDAO();
            boolean paid = cardDao.verifyAndDeduct(con,cardNumber,holderName,expMonth,expYear,cvv,totalAmount);
            System.out.println("paid Value :"+paid);
            if (!paid) {
                con.rollback();
                return false;
            }

            //insert into ordeers
            psOrder = con.prepareStatement("insert into orders(user_id, fullname, phone, address, payment_method, total_amount, status, card_number) values(?,?,?,?,?,?,?,?)",
                Statement.RETURN_GENERATED_KEYS);

            psOrder.setInt(1, userId);
            psOrder.setString(2, fullname);
            psOrder.setString(3, phone);
            psOrder.setString(4, address);
            psOrder.setString(5, "CARD");
            psOrder.setDouble(6, totalAmount);
            psOrder.setString(7, "Paid");
            psOrder.setString(8, cardNumber);
            psOrder.executeUpdate();

            rs = psOrder.getGeneratedKeys();
            rs.next();
            int orderId = rs.getInt(1);

            // insert into order_items
            psItem = con.prepareStatement("insert into order_items(order_id, product_id, quantity, price) values(?,?,?,?)");
            psItem.setInt(1, orderId);
            psItem.setInt(2, productId);
            psItem.setInt(3, qty);
            psItem.setDouble(4, price);
            psItem.executeUpdate();

            // update product stack
            psStock = con.prepareStatement(
                "update products set quantity = quantity - ? where id=?");
            psStock.setInt(1, qty);
            psStock.setInt(2, productId);
            psStock.executeUpdate();

            con.commit(); 
            return true;

        } catch (Exception e) {
            try { 
            	if (con != null) {
            		con.rollback(); 
            	}
            } catch (Exception ex) {
            	e.printStackTrace();
            }
            
            return false;

        } finally {
            try {
                if (rs != null) rs.close();
                if (psProduct != null) psProduct.close();
                if (psOrder != null) psOrder.close();
                if (psItem != null) psItem.close();
                if (psStock != null) psStock.close();
                if (con != null) con.close();
            } catch (Exception e) {}
        }
    }



	// single order cod
    
    
    public boolean placeSingleOrderCOD(int userId,int productId,int qty,String fullname,String phone,String address) 
    {

        Connection con = null;
        PreparedStatement psOrder = null;
        PreparedStatement psItem = null;
        PreparedStatement psStock = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // get product price
            PreparedStatement ps1 =con.prepareStatement("select price from products where id=?");
            ps1.setInt(1, productId);
            rs = ps1.executeQuery();

            if (!rs.next()) {
            	return false;
            }

            double price = rs.getDouble("price");
            double total = price * qty;

            //insert into orders
            psOrder = con.prepareStatement("insert into orders(user_id, fullname, phone, address, payment_method, total_amount, status) values(?,?,?,?,?,?,?)",
                Statement.RETURN_GENERATED_KEYS);

            psOrder.setInt(1, userId);
            psOrder.setString(2, fullname);
            psOrder.setString(3, phone);
            psOrder.setString(4, address);
            psOrder.setString(5, "COD");
            psOrder.setDouble(6, total);
            psOrder.setString(7, "Pending");
            psOrder.executeUpdate();

            rs = psOrder.getGeneratedKeys();
            rs.next();
            int orderId = rs.getInt(1);

            // insert into order_items
            psItem = con.prepareStatement("insert into order_items(order_id, product_id, quantity, price) VALUES(?,?,?,?)");
            psItem.setInt(1, orderId);
            psItem.setInt(2, productId);
            psItem.setInt(3, qty);
            psItem.setDouble(4, price);
            psItem.executeUpdate();

            // update product stock
            psStock = con.prepareStatement("update products set quantity = quantity - ? where  id=?");
            psStock.setInt(1, qty);
            psStock.setInt(2, productId);
            psStock.executeUpdate();

            con.commit();
            return true;

        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) {}
            e.printStackTrace();
            return false;

        } finally {
            try {
                if (rs != null) rs.close();
                if (psOrder != null) psOrder.close();
                if (psItem != null) psItem.close();
                if (psStock != null) psStock.close();
                if (con != null) con.close();
            } catch (Exception e) {}
        }
    }

    
    //cart order with cod
    
    public boolean placeCartOrderCOD(int userId,String fullname,String phone,String address)
    {
        Connection con = null;
        PreparedStatement psCart = null;
        PreparedStatement psOrder = null;
        PreparedStatement psItem = null;
        PreparedStatement psStock = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // get cart items
            psCart = con.prepareStatement("select c.product_id, c.quantity, p.price " +
                "from cart c join products p on c.product_id = p.id " +
                "where c.user_id=?");
            psCart.setInt(1, userId);
            rs = psCart.executeQuery();

            List<Object[]> items = new ArrayList<>();
            double totalAmount = 0;

            while (rs.next()) {
                int pid = rs.getInt("product_id");
                int qty = rs.getInt("quantity");
                double price = rs.getDouble("price");

                totalAmount += price * qty;
                items.add(new Object[]{pid, qty, price});
            }

            if (items.isEmpty()) {
            	return false;
            }

            // insert into orders
            psOrder = con.prepareStatement("insert into orders(user_id, fullname, phone, address, payment_method, total_amount, status) " +
                "values(?,?,?,?,?,?,?)",Statement.RETURN_GENERATED_KEYS);

            psOrder.setInt(1, userId);
            psOrder.setString(2, fullname);
            psOrder.setString(3, phone);
            psOrder.setString(4, address);
            psOrder.setString(5, "COD");
            psOrder.setDouble(6, totalAmount);
            psOrder.setString(7, "Pending");
            psOrder.executeUpdate();

            rs = psOrder.getGeneratedKeys();
            rs.next();
            int orderId = rs.getInt(1);

            // insert order_items
            psItem = con.prepareStatement("insert into order_items(order_id, product_id, quantity, price) values(?,?,?,?)");

            for (Object[] it : items) {
                psItem.setInt(1, orderId);
                psItem.setInt(2, (int) it[0]);
                psItem.setInt(3, (int) it[1]);
                psItem.setDouble(4, (double) it[2]);
                psItem.addBatch();
            }
            psItem.executeBatch();

            // update stock
            psStock = con.prepareStatement("update products set quantity = quantity - ? where id=?");

            for (Object[] it : items) {
                psStock.setInt(1, (int) it[1]);
                psStock.setInt(2, (int) it[0]);
                psStock.addBatch();
            }
            psStock.executeBatch();

            // clear cart
            PreparedStatement clear =con.prepareStatement("delete from cart where user_id=?");
            clear.setInt(1, userId);
            clear.executeUpdate();

            con.commit();
            return true;

        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) {}
            e.printStackTrace();
            return false;

        } finally {
            try {
                if (rs != null) rs.close();
                if (psCart != null) psCart.close();
                if (psOrder != null) psOrder.close();
                if (psItem != null) psItem.close();
                if (psStock != null) psStock.close();
                if (con != null) con.close();
            } catch (Exception e) {}
        }
    }

    
    // cart order with card
    
    public boolean placeCartOrderCARD(int userId,String fullname,String phone,String address,
    		String cardNumber,String holderName,String expMonth, String expYear,String cvv)
    {

        Connection con = null;
        PreparedStatement psCart = null;
        PreparedStatement psOrder = null;
        PreparedStatement psItem = null;
        PreparedStatement psStock = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // get cart items
            psCart = con.prepareStatement("select c.product_id, c.quantity, p.price " +
                "from cart c join products p on c.product_id = p.id " +
                "where c.user_id=?");
            psCart.setInt(1, userId);
            rs = psCart.executeQuery();

            List<Object[]> items = new ArrayList<>();
            double totalAmount = 0;

            while (rs.next()) {
                int pid = rs.getInt("product_id");
                int qty = rs.getInt("quantity");
                double price = rs.getDouble("price");

                totalAmount += price * qty;
                items.add(new Object[]{pid, qty, price});
            }

            if (items.isEmpty()) {
            	return false;
            }

            // verify card and deduct money
            CardDAO cardDao = new CardDAO();
            boolean paid = cardDao.verifyAndDeduct(con, cardNumber, holderName, expMonth, expYear, cvv, totalAmount);
            if (!paid) {
                con.rollback();
                return false;
            }

            // insert order
            psOrder = con.prepareStatement("insert into orders(user_id, fullname, phone, address, payment_method, total_amount, status, card_number) " +
                "values(?,?,?,?,?,?,?,?)",
                Statement.RETURN_GENERATED_KEYS);

            psOrder.setInt(1, userId);
            psOrder.setString(2, fullname);
            psOrder.setString(3, phone);
            psOrder.setString(4, address);
            psOrder.setString(5, "CARD");
            psOrder.setDouble(6, totalAmount);
            psOrder.setString(7, "Paid");
            psOrder.setString(8, cardNumber);
            psOrder.executeUpdate();

            rs = psOrder.getGeneratedKeys();
            rs.next();
            int orderId = rs.getInt(1);

            // insert into items
            psItem = con.prepareStatement(
                "insert into order_items(order_id, product_id, quantity, price) values(?,?,?,?)");

            for (Object[] it : items) {
                psItem.setInt(1, orderId);
                psItem.setInt(2, (int) it[0]);
                psItem.setInt(3, (int) it[1]);
                psItem.setDouble(4, (double) it[2]);
                psItem.addBatch();
            }
            psItem.executeBatch();

            // update stock
            psStock = con.prepareStatement("update products set quantity = quantity - ? where id=?");

            for (Object[] it : items) {
                psStock.setInt(1, (int) it[1]);
                psStock.setInt(2, (int) it[0]);
                psStock.addBatch();
            }
            psStock.executeBatch();

            // clear cart
            PreparedStatement clear =con.prepareStatement("DELETE FROM cart WHERE user_id=?");
            clear.setInt(1, userId);
            clear.executeUpdate();

            con.commit();
            return true;

        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) {}
            e.printStackTrace();
            return false;

        } finally {
            try {
                if (rs != null) rs.close();
                if (psCart != null) psCart.close();
                if (psOrder != null) psOrder.close();
                if (psItem != null) psItem.close();
                if (psStock != null) psStock.close();
                if (con != null) con.close();
            } catch (Exception e) {}
        }
    }


}


