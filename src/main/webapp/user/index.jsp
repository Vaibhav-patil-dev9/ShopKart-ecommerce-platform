<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dao.ProductDAO, model.Product, java.util.*" %>

<%@ include file="include/header.jsp" %>

<%
    ProductDAO ref = new ProductDAO();
    List<Product> productList = ref.getAllProducts();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MyStore+</title>

<style>
/* page bg color */
body {
    background-color: #f1f3f6;
}

/* Product */
.product-wrapper {
    width: 90%;
    margin: 40px auto;
    padding: 20px;

    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 30px;

    background-color: #f8fafc;
    border-radius: 12px;
}

.product-box {
    background: #ffffff;
    border-radius: 16px;
    overflow: hidden;

    box-shadow: 0 10px 25px rgba(15, 23, 42, 0.15);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.product-box:hover {
    transform: translateY(-8px);
    box-shadow: 0 18px 40px rgba(15, 23, 42, 0.25);
}

.product-box img {
    width: 100%;
    height: 200px;
    object-fit: contain;
    padding: 12px;
}

/* product info */
.product-info {
    padding: 15px;
    text-align: center;
}

.product-info h4 {
    margin: 6px 0;
    font-size: 16px;
}

.product-info p {
    font-size: 14px;
    color: #475569;
}

.product-cost {
    font-size: 20px;
    font-weight: bold;
    color: #0f766e;
    margin-top: 8px;
}

/* ---------- BUTTONS ---------- */
.action-buttons {
    display: flex;
    justify-content: center;
    gap: 10px;
    margin-top: 12px;
}

.action-buttons button {
    padding: 8px 16px;
    border: none;
    border-radius: 20px;
    cursor: pointer;
    font-weight: bold;
}

.btn-add {
    background: #22c55e;
    color: white;
}

.btn-buy {
    background: #3b82f6;
    color: white;
}
</style>

</head>

<body>

<!-- products -->
<div class="product-wrapper">

<%
if (productList != null && !productList.isEmpty()) {
    for (Product p : productList) {
%>

    <div class="product-box">

        <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>"
             alt="<%=p.getName()%>">

        <div class="product-info">
            <h4><%=p.getName()%></h4>
            <p><b>Brand:</b> <%=p.getBrand()%></p>
            <p><%=p.getDescription()%></p>

            <div class="product-cost">
                ₹ <%=p.getPrice()%>
            </div>

            <p>Available: <%=p.getQuantity()%></p>

            <div class="action-buttons">

                <form action="<%=request.getContextPath()%>/add-to-cart" method="post">
                    <input type="hidden" name="id" value="<%=p.getId()%>">
                    <input type="hidden" name="qty" value="1">		
                    <button class="btn-add">Add to Cart</button>
                </form>

                <form action="product-detail.jsp" method="get">
                    <input type="hidden" name="id" value="<%=p.getId()%>">
                    <button class="btn-buy">Buy Now</button>
                </form>

            </div>
        </div>
    </div>

<%
    }
} else {
%>
    <p style="text-align:center; width:100%;">No products available</p>
<%
}
%>

</div>

<%@ include file="include/footer.jsp" %>

</body>
</html>
