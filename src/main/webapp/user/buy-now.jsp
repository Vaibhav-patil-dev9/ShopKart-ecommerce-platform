<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ProductDAO,model.Product" %>
<%@ include file="include/header.jsp" %>

<%
String idParam = request.getParameter("id");
String qtyParam = request.getParameter("qty");
System.out.println(idParam + "  " + qtyParam);

if (idParam == null || qtyParam == null) {
    response.sendRedirect("index.jsp");
    return;
}

int id = Integer.parseInt(idParam);
int qty = Integer.parseInt(qtyParam);
System.out.println(id + "  " + qty);
    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);

    if(qty > p.getQuantity()){
        response.sendRedirect("product-detail.jsp?id="+id+"&msg=Out-of-Stock");
        return;
    }

    double total = p.getPrice() * qty;
%>

<style>
/* ---------- BUY NOW PAGE ---------- */
.buy-page {
    width: 90%;
    max-width: 1000px;
    margin: 40px auto;
}
.buy-card {
    background: #ffffff;
    border-radius: 18px;
    padding: 30px;
    box-shadow: 0 12px 30px rgba(15,23,42,0.18);
}
.buy-title {
    font-size: 26px;
    font-weight: bold;
    text-align: center;
    margin-bottom: 30px;
}
.buy-layout {
    display: grid;
    grid-template-columns: 1fr 1.4fr;
    gap: 30px;
}
.product-box {
    text-align: center;
}
.product-img {
    width: 100%;
    max-height: 220px;
    object-fit: contain;
    background: #f8fafc;
    border-radius: 14px;
    padding: 12px;
    margin-bottom: 10px;
}
.product-name {
    font-weight: bold;
    font-size: 16px;
}
.product-brand {
    color: #64748b;
    font-size: 14px;
}
.product-price {
    font-size: 22px;
    font-weight: bold;
    color: #dc2626;
    margin-top: 6px;
}
.summary-box {
    background: #f8fafc;
    border-radius: 14px;
    padding: 22px;
}
.summary-box h4 {
    margin-bottom: 15px;
}
.summary-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 10px;
    font-size: 15px;
}
.summary-row.total {
    font-size: 20px;
    font-weight: bold;
}
.primary-btn {
    width: 100%;
    padding: 14px;
    margin-top: 20px;
    background: #3b82f6;
    border: none;
    border-radius: 10px;
    color: white;
    font-size: 16px;
    cursor: pointer;
}
.primary-btn:hover {
    background: #2563eb;
}
.secondary-btn {
    width: 100%;
    padding: 12px;
    margin-top: 10px;
    background: transparent;
    border: 1px solid #334155;
    border-radius: 10px;
    cursor: pointer;
}
</style>

<div class="buy-page">
    <div class="buy-card">
        <div class="buy-title">🧾 Checkout</div>
        <div class="buy-layout">

            <!-- PRODUCT INFO -->
            <div class="product-box">
                <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>"
                     class="product-img">
                <div class="product-name"><%=p.getName()%></div>
                <div class="product-brand">Brand: <%=p.getBrand()%></div>
                <div class="product-price">₹ <%=p.getPrice()%></div>
            </div>

            <!-- ORDER SUMMARY -->
            <div>
                <div class="summary-box">
                    <h4>Order Summary</h4>
                    <div class="summary-row">
                        <span>Price</span>
                        <span>₹ <%=p.getPrice()%></span>
                    </div>
                    <div class="summary-row">
                        <span>Quantity</span>
                        <span><%=qty%></span>
                    </div>
                    <div class="summary-row">
                        <span>Delivery</span>
                        <span style="color:#16a34a;">FREE</span>
                    </div>
                    <hr>
                    <div class="summary-row total">
                        <span>Total</span>
                        <span>₹ <%=total%></span>
                    </div>
                </div>

                <!-- Forward to checkout-buy.jsp -->
                <form action="checkout-buy.jsp" method="post">
                    <input type="hidden" name="productId" value="<%=id%>">
                    <input type="hidden" name="qty" value="<%=qty%>">
                    <input type="hidden" name="total" value="<%=total%>">
                    <button type="submit" class="primary-btn">
                        Continue to Checkout
                    </button>
                </form>

                <button class="secondary-btn" onclick="history.back()">← Back</button>
            </div>
        </div>
    </div>
</div>

<%@ include file="include/footer.jsp" %>