	<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="dao.ProductDAO" %>
<%@ page import="model.Product" %>

<%@ include file="include/header.jsp" %>
<%@ include file="include/sidebar.jsp" %>

<%
    ProductDAO dao = new ProductDAO();
    String search = request.getParameter("search");

    List<Product> products;
    if (search != null && !search.trim().isEmpty()) {
        products = dao.searchProducts(search.trim());
    } else {
        products = dao.getAllProducts();
    }
%>

<div class="content-area">

    <!-- PAGE HEADER -->
    <div class="page-header">
        <h2>Manage Products</h2>

        <form method="get" class="search-box">
            <input type="text"
                   name="search"
                   placeholder="Search product..."
                   value="<%= search == null ? "" : search %>">
            <button type="submit">🔍</button>
        </form>
    </div>

    <!-- PRODUCT GRID -->
    <div class="product-grid">

        <% if (!products.isEmpty()) {
            for (Product p : products) { %>

        <div class="product-card">

            <!-- IMAGE -->
            <img src="../product-images/<%= p.getImage1() %>"
                 class="product-img">

            <!-- BODY -->
            <div class="product-body">
                <h4><%= p.getName() %></h4>
                <p class="brand"><%= p.getBrand() %></p>

                <p class="price">₹ <%= p.getPrice() %></p>

                <!-- AVAILABLE COUNT -->
                <p class="stock <%= p.getQuantity() == 0 ? "out" : "in" %>">
                    Available: <b><%= p.getQuantity() %></b>
                </p>
            </div>

            <!-- ACTIONS -->
            <div class="product-actions">
                <a href="edit-product.jsp?id=<%=p.getId()%>" class="btn edit">
                    ✏ Edit
                </a>
                <a href="../DeleteProduct?id=<%=p.getId()%>"
                   onclick="return confirm('Delete product?')"
                   class="btn delete">
                    🗑 Delete
                </a>
            </div>

        </div>

        <% } } else { %>
            <p class="empty">No Products Found</p>
        <% } %>

    </div>

</div>

<style>
/* ---------- PAGE ---------- */
.content-area {
    padding: 30px;
    background: #f8fafc;
}

/* ---------- HEADER ---------- */
.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
}

.page-header h2 {
    font-size: 26px;
    font-weight: bold;
}

/* ---------- SEARCH ---------- */
.search-box {
    display: flex;
    gap: 8px;
}

.search-box input {
    padding: 8px 12px;
    border-radius: 8px;
    border: 1px solid #cbd5f5;
    font-size: 14px;
}

.search-box button {
    padding: 8px 14px;
    background: #1e293b;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
}

/* ---------- GRID ---------- */
.product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
    gap: 22px;
}

/* ---------- CARD ---------- */
.product-card {
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 10px 25px rgba(15,23,42,0.12);
    overflow: hidden;
    transition: 0.3s ease;
    display: flex;
    flex-direction: column;
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 18px 40px rgba(15,23,42,0.18);
}

/* IMAGE */
.product-img {
    width: 100%;
    height: 160px;
    object-fit: contain;
    background: #f1f5f9;
    padding: 10px;
}

/* BODY */
.product-body {
    padding: 14px;
    text-align: center;
}

.product-body h4 {
    font-size: 16px;
    margin-bottom: 4px;
}

.brand {
    font-size: 13px;
    color: #64748b;
}

.price {
    font-size: 18px;
    font-weight: bold;
    color: #2563eb;
    margin: 6px 0;
}

/* STOCK */
.stock {
    font-size: 13px;
    font-weight: 600;
    margin-top: 6px;
}

.stock.in {
    color: #15803d;
}

.stock.out {
    color: #b91c1c;
}

/* ACTIONS */
.product-actions {
    display: flex;
    justify-content: space-between;
    padding: 12px;
    border-top: 1px solid #e2e8f0;
}

.btn {
    padding: 6px 14px;
    border-radius: 8px;
    font-size: 14px;
    text-decoration: none;
    cursor: pointer;
}

.edit {
    background: #facc15;
    color: #000;
}

.delete {
    background: #ef4444;
    color: #fff;
}

/* EMPTY */
.empty {
    font-size: 16px;
    color: #64748b;
}
</style>

<%@ include file="include/footer.jsp" %>
