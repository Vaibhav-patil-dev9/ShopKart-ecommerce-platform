<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>
<%@ page import="dao.CartDAO, model.Product, java.util.*" %>

<%
    CartDAO cartDao = new CartDAO();
    List<Product> cart = cartDao.getCartProducts(userId);

    double grandTotal = 0;
    for (Product p : cart) {
        grandTotal += p.getPrice() * p.getQuantity();
    }
%>

<style>
/* ---------- CART PAGE ---------- */
.cart-page {
    width: 90%;
    max-width: 1100px;
    margin: 30px auto;
}

/* TITLE */
.cart-title {
    font-size: 26px;
    font-weight: bold;
    margin-bottom: 20px;
}

/* EMPTY */
.empty-cart {
    text-align: center;
    color: #64748b;
    font-size: 18px;
    padding: 40px;
    background: #f8fafc;
    border-radius: 12px;
}

/* CART ITEM */
.cart-item {
    display: flex;
    gap: 20px;
    padding: 16px;
    background: #ffffff;
    border-radius: 14px;
    margin-bottom: 16px;
    box-shadow: 0 8px 20px rgba(15,23,42,0.12);
}

/* IMAGE */
.cart-img img {
    width: 110px;
    height: 110px;
    object-fit: contain;
}

/* DETAILS */
.cart-details {
    flex: 1;
}

.cart-details h4 {
    margin: 0;
    font-size: 18px;
}

.cart-price {
    font-size: 18px;
    font-weight: bold;
    color: #0f766e;
    margin: 6px 0;
}

/* ACTIONS */
.cart-actions {
    display: flex;
    align-items: center;
    gap: 15px;
    margin-top: 10px;
}

.qty-input {
    width: 60px;
    padding: 6px;
    text-align: center;
}

.qty-btn {
    padding: 6px 10px;
    background: #22c55e;
    border: none;
    color: white;
    border-radius: 6px;
    cursor: pointer;
}

.remove-btn {
    background: transparent;
    border: none;
    color: #ef4444;
    cursor: pointer;
    font-weight: bold;
}

/* SUMMARY */
.cart-summary {
    background: #0f172a;
    color: white;
    padding: 20px;
    border-radius: 14px;
    margin-top: 30px;
}

.cart-summary h3 {
    margin: 0 0 10px;
}

.checkout-btn {
    width: 100%;
    margin-top: 15px;
    padding: 12px;
    background: #3b82f6;
    border: none;
    border-radius: 10px;
    color: white;
    font-size: 16px;
    cursor: pointer;
}

.checkout-btn:hover {
    background: #2563eb;
}
</style>

<div class="cart-page">

    <div class="cart-title">🛒 My Cart</div>

    <% if (cart.isEmpty()) { %>
        <div class="empty-cart">
            Your cart is empty 😔
        </div>
    <% } else { %>

        <% for (Product p : cart) { 
               double total = p.getPrice() * p.getQuantity();
        %>

        <div class="cart-item">

            <div class="cart-img">
                <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>">
            </div>

            <div class="cart-details">
                <h4><%= p.getName() %></h4>

                <div class="cart-price">
                    ₹ <%= p.getPrice() %>
                </div>

                <div>Total: ₹ <%= total %></div>

                <div class="cart-actions">
                    <form action="<%=request.getContextPath()%>/update-cart" method="post">
                        <input type="hidden" name="cartId" value="<%= p.getCartId() %>">
                        <input type="number" name="qty" min="1"
                               value="<%= p.getQuantity() %>"
                               class="qty-input">
                        <button class="qty-btn">Update</button>
                    </form>

                    <a href="<%=request.getContextPath()%>/remove-cart-item?cid=<%=p.getCartId()%>"
                       class="remove-btn">
                       Remove
                    </a>
                </div>
            </div>

        </div>

        <% } %>

        <div class="cart-summary">
            <h3>Grand Total</h3>
            <h2>₹ <%= grandTotal %></h2>

            <a href="<%=request.getContextPath()%>/user/checkout.jsp">
                <button class="checkout-btn">Proceed to Checkout</button>
            </a>
        </div>

    <% } %>

</div>

<%@ include file="include/footer.jsp" %>
