<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>

<%
    String productId = request.getParameter("productId");
    String qty = request.getParameter("qty");
    String total = request.getParameter("total");
%>

<style>
.checkout-page {
    width: 90%;
    max-width: 900px;
    margin: 30px auto;
}
.checkout-title {
    font-size: 26px;
    font-weight: bold;
    margin-bottom: 20px;
}
.back-btn {
    background: transparent;
    border: 1px solid #334155;
    padding: 6px 14px;
    border-radius: 6px;
    cursor: pointer;
    color: #334155;
    margin-bottom: 20px;
}
.back-btn:hover {
    background-color: #e2e8f0;
}
.checkout-card {
    background: #ffffff;
    border-radius: 16px;
    padding: 24px;
    box-shadow: 0 10px 25px rgba(15,23,42,0.15);
}
.checkout-form {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
}
.full {
    grid-column: span 2;
}
.checkout-card label {
    font-weight: bold;
    font-size: 14px;
    margin-bottom: 6px;
    display: block;
}
.checkout-card input,
.checkout-card textarea {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #cbd5f5;
    font-size: 14px;
}
.checkout-card textarea {
    resize: vertical;
}
.checkout-summary {
    margin-top: 20px;
    padding: 16px;
    background: #f8fafc;
    border-radius: 12px;
    font-size: 18px;
    font-weight: bold;
    text-align: right;
}
.place-order-btn {
    margin-top: 20px;
    width: 100%;
    padding: 14px;
    background: #3b82f6;
    border: none;
    border-radius: 10px;
    color: white;
    font-size: 16px;
    cursor: pointer;
}
.place-order-btn:hover {
    background: #2563eb;
}
</style>

<div class="checkout-page">
    <button class="back-btn" onclick="window.history.back();">← Back</button>
    <div class="checkout-title">🧾 Checkout</div>

    <div class="checkout-card">
        <form action="<%=request.getContextPath()%>/user/payment.jsp"
              method="post"
              class="checkout-form">

            <!-- Hidden fields for single product -->
            <input type="hidden" name="productId" value="<%=productId%>">
            <input type="hidden" name="qty" value="<%=qty%>">
            <input type="hidden" name="total" value="<%=total%>">

            <div>
                <label>Full Name</label>
                <input type="text" name="fullname" required>
            </div>

            <div>
                <label>Phone</label>
                <input type="text" name="phone" required>
            </div>

            <div class="full">
                <label>Delivery Address</label>
                <textarea name="address" rows="3" required></textarea>
            </div>

            <div class="checkout-summary full">
                Total Amount: ₹ <%= total %>
            </div>

            <div class="full">
                <button type="submit" class="place-order-btn">
                    Place Order
                </button>
            </div>
        </form>
    </div>
</div>

<%@ include file="include/footer.jsp" %>