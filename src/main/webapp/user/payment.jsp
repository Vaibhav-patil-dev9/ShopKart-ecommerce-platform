<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>

<%
    String fullname = request.getParameter("fullname");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String total = request.getParameter("total");
    String isCart = request.getParameter("cart"); // null for single, "true" for cart
    
%>

<style>
.payment-page{
    max-width:700px;
    margin:40px auto;
    background:#fff;
    padding:28px;
    border-radius:16px;
    box-shadow:0 15px 35px rgba(0,0,0,0.15);
}
.payment-title{
    font-size:26px;
    font-weight:700;
    margin-bottom:20px;
}
.payment-option{
    display:flex;
    align-items:center;
    gap:12px;
    padding:14px;
    border:1px solid #e5e7eb;
    border-radius:12px;
    margin-bottom:12px;
    cursor:pointer;
}
.payment-option:hover{
    border-color:#3b82f6;
    background:#f8fafc;
}
.payment-summary{
    margin-top:20px;
    font-size:20px;
    font-weight:700;
    text-align:right;
}
.pay-btn{
    margin-top:20px;
    width:100%;
    padding:14px;
    border:none;
    border-radius:12px;
    background:#2563eb;
    color:#fff;
    font-size:16px;
    cursor:pointer;
}
.pay-btn:hover{
    background:#1d4ed8;
}
</style>

<div class="payment-page">

    <div class="payment-title">💳 Select Payment Method</div>

    <form action="redirect-payment.jsp" method="post">

        <!-- COMMON DATA -->
        <input type="hidden" name="fullname" value="<%=fullname%>">
        <input type="hidden" name="phone" value="<%=phone%>">
        <input type="hidden" name="address" value="<%=address%>">
        <input type="hidden" name="total" value="<%=total%>">

        <%-- CART FLAG --%>
        <% if(isCart != null){ %>
            <input type="hidden" name="cart" value="true">
        <% } %>

        <%-- SINGLE PRODUCT DATA (only if exists) --%>
        <%
    		String productId = request.getParameter("productId");
    		String qty = request.getParameter("qty");
		%>

		<% if(productId != null && qty != null){ %>
    		<input type="hidden" name="productId" value="<%=productId%>">
    		<input type="hidden" name="qty" value="<%=qty%>">
		<% } %>


        <label class="payment-option">
            <input type="radio" name="payment" value="COD" required>
            Cash on Delivery
        </label>

        <label class="payment-option">
            <input type="radio" name="payment" value="CARD">
            Credit / Debit Card
        </label>

        <div class="payment-summary">
            Total: ₹ <%= total %>
        </div>

        <button class="pay-btn">Continue & Place Order</button>
    </form>

</div>

<%@ include file="include/footer.jsp" %>
