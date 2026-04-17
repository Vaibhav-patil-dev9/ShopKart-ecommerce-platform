<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String payment = request.getParameter("payment");
    String fullname = request.getParameter("fullname");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String total = request.getParameter("total");

    String productId = request.getParameter("productId"); // null for cart
    String qty = request.getParameter("qty");
    String isCart = request.getParameter("cart"); // "true" for cart
%>

<style>
.redirect-box{
    max-width:500px;
    margin:120px auto;
    text-align:center;
    padding:30px;
    background:#fff;
    border-radius:14px;
    box-shadow:0 12px 30px rgba(0,0,0,0.15);
}
.loader{
    margin:20px auto;
    width:40px;
    height:40px;
    border:4px solid #e5e7eb;
    border-top:4px solid #2563eb;
    border-radius:50%;
    animation:spin 1s linear infinite;
}
@keyframes spin{
    100%{ transform:rotate(360deg); }
}
</style>

<div class="redirect-box">
    <h3>Placing your order...</h3>
    <div class="loader"></div>
</div>

<%-- COD PAYMENT --%>
<% if("COD".equals(payment)){ %>


	<form id="autoForm"
      	action="<%=request.getContextPath()%>/<%= ("true".equals(isCart) ? "place-order" : "place-order-single")
 %>"
      	method="post">

    	<input type="hidden" name="fullname" value="<%=fullname%>">
    	<input type="hidden" name="phone" value="<%=phone%>">
    	<input type="hidden" name="address" value="<%=address%>">
    	<input type="hidden" name="payment" value="COD">
    	<input type="hidden" name="total" value="<%=total%>">

    	<% if(isCart != null){ %>
        		<input type="hidden" name="cart" value="true">
    	<% } else { %>
        		<input type="hidden" name="productId" value="<%=productId%>">
        		<input type="hidden" name="qty" value="<%=qty%>">
    	<% } %>
	</form>

	<script>
    	document.getElementById("autoForm").submit();
	</script>

	<% return; } %>

<%-- CARD PAYMENT (FUTURE EXTENSION) --%>
<% if("CARD".equals(payment)){ %>


	<form id="automateForm"
      	action="<%=request.getContextPath()%>/user/card-payment.jsp"
      	method="post">

    	<input type="hidden" name="fullname" value="<%=fullname%>">
    	<input type="hidden" name="phone" value="<%=phone%>">
    	<input type="hidden" name="address" value="<%=address%>">
    	<input type="hidden" name="payment" value="CARD">
    	<input type="hidden" name="total" value="<%=total%>">

    	<% if(isCart != null){ %>
        		<input type="hidden" name="cart" value="true">
    	<% } else { %>
        		<input type="hidden" name="productId" value="<%=productId%>">
        		<input type="hidden" name="qty" value="<%=qty%>">
    	<% } %>
	</form>

	<script>
    	document.getElementById("automateForm").submit();
	</script>

	<% return; } %>