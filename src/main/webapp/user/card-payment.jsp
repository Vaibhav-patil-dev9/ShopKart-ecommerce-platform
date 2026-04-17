<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Receive data from redirect-payment.jsp or Servlet
    String fullname = request.getParameter("fullname");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String payment = request.getParameter("payment");
    String total = request.getParameter("total");
    String msg = request.getParameter("msg");
    String cart = request.getParameter("cart");
    String  productId = request.getParameter("productId");
    String  qty = request.getParameter("qty");

    
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Secure Card Payment</title>

<style>
/* ---------- PAGE ---------- */
body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: linear-gradient(135deg, #1e293b, #0f172a);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* ---------- CARD ---------- */
.payment-card {
    width: 100%;
    max-width: 420px;
    background: #ffffff;
    border-radius: 18px;
    padding: 30px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.35);
}

/* HEADER */
.payment-header {
    text-align: center;
    margin-bottom: 20px;
}

.payment-header h2 {
    margin: 0;
    font-size: 24px;
}

.payment-header p {
    margin-top: 6px;
    color: #64748b;
    font-size: 14px;
}

/* TOTAL */
.amount-box {
    background: #f8fafc;
    padding: 14px;
    border-radius: 12px;
    text-align: center;
    font-size: 18px;
    font-weight: bold;
    margin-bottom: 20px;
}

/* ERROR */
.error-box {
    background: #fee2e2;
    color: #991b1b;
    padding: 10px;
    border-radius: 8px;
    font-size: 14px;
    margin-bottom: 15px;
}

/* FORM */
.form-group {
    margin-bottom: 15px;
}

label {
    font-weight: 600;
    font-size: 14px;
    display: block;
    margin-bottom: 6px;
}

input, select {
    width: 100%;
    padding: 12px;
    border-radius: 10px;
    border: 1px solid #cbd5f5;
    font-size: 14px;
    outline: none;
}

input:focus, select:focus {
    border-color: #3b82f6;
    box-shadow: 0 0 0 2px rgba(59,130,246,0.15);
}

/* ROW */
.row {
    display: flex;
    gap: 12px;
}

/* BUTTONS */
.pay-btn {
    width: 100%;
    padding: 14px;
    background: #3b82f6;
    border: none;
    border-radius: 12px;
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

.pay-btn:hover {
    background: #2563eb;
}

.back-btn {
    margin-top: 12px;
    width: 100%;
    padding: 12px;
    background: transparent;
    border: 1px solid #334155;
    border-radius: 12px;
    cursor: pointer;
    font-size: 14px;
}
</style>
</head>

<body>

<div class="payment-card">

    <div class="payment-header">
        <h2>💳 Secure Card Payment</h2>
        <p>Enter your card details to continue</p>
    </div>

    <div class="amount-box">
        Pay ₹ <%= total %>
    </div>

    <% if (msg != null) { %>
        <div class="error-box"><%= msg %></div>
    <% } %>

    <form action="../card-payment" method="post">

        <!-- Hidden values (LOGIC SAME) -->
        <input type="hidden" name="fullname" value="<%= fullname %>">
        <input type="hidden" name="phone" value="<%= phone %>">
        <input type="hidden" name="address" value="<%= address %>">
        <input type="hidden" name="total" value="<%= total %>">
        <input type="hidden" name="payment" value="<%= payment %>">
        <input type="hidden" name="cart" value="<%= cart %>">
		<input type="hidden" name="productId" value="<%= productId %>">
		<input type="hidden" name="qty" value="<%= qty %>">
		
        <div class="form-group">
            <label>Card Number</label>
            <input type="text" name="cardNumber" maxlength="16" placeholder="1234 5678 9012 3456" required>
        </div>

        <div class="form-group">
            <label>Card Holder Name</label>
            <input type="text" name="holderName" placeholder="Name on card" required>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Expiry Month</label>
                <select name="expMonth" required>
                    <option value="">MM</option>
                    <option>01</option><option>02</option><option>03</option>
                    <option>04</option><option>05</option><option>06</option>
                    <option>07</option><option>08</option><option>09</option>
                    <option>10</option><option>11</option><option>12</option>
                </select>
            </div>

            <div class="form-group">
                <label>Expiry Year</label>
                <select name="expYear" required>
                    <option value="">YYYY</option>
                    <option>2025</option><option>2026</option><option>2027</option>
                    <option>2028</option><option>2029</option><option>2030</option>
                </select>
            </div>
        </div>

        <div class="form-group">
            <label>CVV</label>
            <input type="password" name="cvv" maxlength="3" placeholder="***" required>
        </div>

        <button type="submit" class="pay-btn">
            Pay ₹ <%= total %>
        </button>

    </form>

    <button class="back-btn" onclick="window.history.back()">
        ← Back
    </button>

</div>

</body>
</html>
