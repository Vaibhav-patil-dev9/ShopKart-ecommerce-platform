package dao;

import java.sql.*;
import java.util.*;
import model.CartItem;
import model.Product;
import util.DBConnection;
public class CartDAO {

    // Fetch cart products
    public List<Product> getCartProducts(int userId) {
        List<Product> list = new ArrayList<>();
        String sql = """
            select c.id as cart_id, c.quantity, p.id as product_id, p.name, p.price, p.image1 
        		     from cart c 
        		     join products p on c.product_id = p.id
                     where c.user_id = ?
            """;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, userId);
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("product_id"));
                p.setName(rs.getString("name"));
                p.setPrice(rs.getDouble("price"));
                p.setImage1(rs.getString("image1"));
                p.setQuantity(rs.getInt("quantity"));
                p.setCartId(rs.getInt("cart_id"));   	
                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }


    // Update quantity
    public boolean updateQuantity(int cartId, int qty) {
        String sql = "update cart set quantity=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, qty);
            pst.setInt(2, cartId);

            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }


    // Remove cart item
    public boolean removeItem(int cartId) {
        String sql = "delete from cart where id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, cartId);
            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }




    public boolean addToCart(CartItem item) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            
            String checkSql = "SELECT * FROM cart WHERE user_id=? AND product_id=?";
            PreparedStatement pst = conn.prepareStatement(checkSql);
            pst.setInt(1, item.getUserId());
            pst.setInt(2, item.getProductId());
            ResultSet rs = pst.executeQuery();

            if(rs.next()) {
                String updateSql = "UPDATE cart SET quantity = quantity + ? WHERE user_id=? AND product_id=?";
                PreparedStatement pst2 = conn.prepareStatement(updateSql);
                pst2.setInt(1, item.getQuantity());
                pst2.setInt(2, item.getUserId());
                pst2.setInt(3, item.getProductId());
                f = pst2.executeUpdate() > 0;
            } else {
                String sql = "INSERT INTO cart(user_id, product_id, quantity) VALUES (?,?,?)";
                PreparedStatement pst3 = conn.prepareStatement(sql);
                pst3.setInt(1, item.getUserId());
                pst3.setInt(2, item.getProductId());
                pst3.setInt(3, item.getQuantity());
                f = pst3.executeUpdate() > 0;
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return f;
    }
   
    
    public boolean updateQty(int cartId, int qty) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE cart SET quantity=? WHERE id=?";
            
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, qty);
            pst.setInt(2, cartId);
            
            f = pst.executeUpdate() > 0;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return f;
    }


   
    public boolean addToCart(int userId, int productId, int qty) {
        try (Connection con = DBConnection.getConnection()) {

            // get product stock
            PreparedStatement ps =con.prepareStatement("select quantity from products where id=?");
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
            	return false;
            }

            int stock = rs.getInt("quantity");

            // check existing cart qty
            PreparedStatement ps2 =con.prepareStatement("select quantity from cart where user_id=? and product_id=?");
            ps2.setInt(1, userId);
            ps2.setInt(2, productId);
            ResultSet rs2 = ps2.executeQuery();

            int existingQty = 0;
            if (rs2.next()) {
                existingQty = rs2.getInt("quantity");
            }

            // stock validation
            if (existingQty + qty > stock) {
                return false; //product ou of stock
            }

            // insert or update cart
            if (existingQty > 0) {
                PreparedStatement ps3 =con.prepareStatement("update cart set quantity=? where user_id=? and product_id=?");
                ps3.setInt(1, existingQty + qty);
                ps3.setInt(2, userId);
                ps3.setInt(3, productId);
                ps3.executeUpdate();
            } else {
                PreparedStatement ps4 =con.prepareStatement("insert into cart(user_id, product_id, quantity) values (?,?,?)");
                ps4.setInt(1, userId);
                ps4.setInt(2, productId);
                ps4.setInt(3, qty);
                ps4.executeUpdate();
            }

            return true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

 // get quantity already in cart
    public int getCartQty(int userId, int productId) {
        String sql = "select quantity from cart where user_id=? and product_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, userId);
            pst.setInt(2, productId);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                return rs.getInt("quantity");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

   

    public boolean updateQuantity(int userId, int productId, int quantity) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE cart SET quantity=? WHERE user_id=? AND product_id=?";
            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, quantity);
            pst.setInt(2, userId);
            pst.setInt(3, productId);
            return pst.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean removeItem(int userId, int productId) {
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement pst = conn.prepareStatement("DELETE FROM cart WHERE user_id=? AND product_id=?");
            pst.setInt(1, userId);
            pst.setInt(2, productId);
            return pst.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public boolean updateQuantityForUser(int productId, int userId, int qty) {
        String sql = "UPDATE cart SET quantity = ? WHERE product_id = ? AND user_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(sql)) {
            pst.setInt(1, qty);
            pst.setInt(2, productId);
            pst.setInt(3, userId);
            int updated = pst.executeUpdate();
            return updated > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
 // get product id using cart id
    public int getProductIdByCartId(int cartId) {
        String sql = "select product_id from cart where id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, cartId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                return rs.getInt("product_id");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
 // get stock quantity from products table
    public int getProductStock(int productId) {
        String sql = "select quantity from products where id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, productId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                return rs.getInt("quantity");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

}
