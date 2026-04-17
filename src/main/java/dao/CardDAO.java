package dao;

import java.sql.*;
import util.DBConnection;

public class CardDAO {

    //verify plus deduct balance
    public boolean verifyAndDeduct(Connection con,String cardNumber,String holderName,String expMonth,
    		String expYear,String cvv,double amount) throws SQLException {

        String sql = """
            select balance from bank_card
            where card_number=? and holder_name=?
              and exp_month=? and exp_year=? and cvv=?
        """;
        
//        System.out.println("inside verifyAndDeduct method of cardDAO");
//        System.out.println("connection" + con);
        
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, cardNumber);
            ps.setString(2, holderName);
            ps.setString(3, expMonth);
            ps.setString(4, expYear);
            ps.setString(5, cvv);

            ResultSet rs = ps.executeQuery();
            if (!rs.next()) return false;

            double balance = rs.getDouble("balance");
            System.out.println("Balance from database:"+balance);
            if (balance < amount) return false;
        }

        // deduct
        try (PreparedStatement ps =
                con.prepareStatement(
                    "UPDATE bank_card SET balance = balance - ? WHERE card_number=?")) {

            ps.setDouble(1, amount);
            ps.setString(2, cardNumber);
            ps.executeUpdate();
        }

        return true;
    }
}
