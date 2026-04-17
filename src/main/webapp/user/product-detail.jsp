
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="dao.ProductDAO, model.Product" %>
<%@ include file="include/header.jsp" %>

<%
    String idParam = request.getParameter("id");
    if (idParam == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    int id;
    try {
        id = Integer.parseInt(idParam);
    } catch (Exception e) {
        response.sendRedirect("index.jsp");
        return;
    }
	System.out.println(id+1);
    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);
    System.out.println("Product ="+ p);
    if (p == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    int stock = p.getQuantity();
    System.out.println(stock);
    boolean loggedIn = session.getAttribute("userId") != null;

    String msg = request.getParameter("msg");
    boolean outOfStockMsg = "Out of Stock".equals(msg) || stock == 0;
%>

<style>
/* ---------- PAGE ---------- */
.product-page {
    width: 92%;
    max-width: 1200px;
    margin: 30px auto;
}

/* BACK */
.back-btn {
    background: transparent;
    border: 1px solid #334155;
    padding: 6px 14px;
    border-radius: 8px;
    cursor: pointer;
    margin-bottom: 20px;
}

/* CARD */
.product-card {
    background: #ffffff;
    border-radius: 18px;
    padding: 30px;
    box-shadow: 0 12px 30px rgba(15,23,42,0.15);
}

/* LAYOUT */
.product-layout {
    display: grid;
    grid-template-columns: 1fr 1.3fr;
    gap: 50px;
}

/* IMAGE */
.main-img {
    width: 100%;
    height: 420px;
    object-fit: contain;
    background: #f8fafc;
    border-radius: 16px;
}

/* THUMBS */
.thumb-row {
    display: flex;
    gap: 12px;
    justify-content: center;
    margin-top: 14px;
}

.thumb {
    width: 72px;
    height: 72px;
    object-fit: contain;
    border-radius: 10px;
    padding: 6px;
    cursor: pointer;
    background: #ffffff;
    border: 2px solid transparent;
    transition: 0.2s ease;
}

.thumb:hover {
    transform: translateY(-2px);
}

.thumb.active {
    border-color: #3b82f6;
    box-shadow: 0 0 0 2px rgba(59,130,246,0.2);
}

/* DETAILS */
.product-title {
    font-size: 28px;
    font-weight: 700;
}

.product-brand {
    color: #64748b;
    margin: 6px 0 12px;
}

.product-price {
    font-size: 26px;
    font-weight: 700;
    color: #dc2626;
    margin-bottom: 16px;
}

.product-desc {
    color: #334155;
    line-height: 1.6;
}

/* STOCK */
.stock-error {
    background: #fee2e2;
    color: #991b1b;
    padding: 10px;
    border-radius: 10px;
    font-weight: bold;
    margin: 14px 0;
}

/* QTY */
.qty-box {
    margin: 18px 0;
}

.qty-box input {
    width: 90px;
    padding: 8px;
    border-radius: 8px;
    border: 1px solid #cbd5f5;
}

/* CTA */
.cta-box {
    margin-top: 20px;
}

.action-btn {
    width: 100%;
    padding: 14px;
    border-radius: 12px;
    font-size: 16px;
    cursor: pointer;
    border: none;
    font-weight: bold;
}

.add-btn {
    background: #22c55e;
    color: white;
    margin-bottom: 12px;
}

.buy-btn {
    background: #3b82f6;
    color: white;
}

/* SPECS */
.specs {
    margin-top: 40px;
    background: #f8fafc;
    padding: 24px;
    border-radius: 16px;
}
</style>

<div class="product-page">

    <button class="back-btn" onclick="history.back()">← Back</button>

    <div class="product-card">

        <div class="product-layout">

            <!-- IMAGE -->
            <div>
                <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>"
                     class="main-img">

                <div class="thumb-row">
                    <% if (p.getImage1() != null) { %>
                        <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>"
                             class="thumb active">
                    <% } %>
                    <% if (p.getImage2() != null && !p.getImage2().isEmpty()) { %>
                        <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage2()%>"
                             class="thumb">
                    <% } %>
                    <% if (p.getImage3() != null && !p.getImage3().isEmpty()) { %>
                        <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage3()%>"
                             class="thumb">
                    <% } %>
                </div>
            </div>

            <!-- DETAILS -->
            <div>
                <div class="product-title"><%= p.getName() %></div>
                <div class="product-brand">Brand: <%= p.getBrand() %></div>
                <div class="product-price">₹ <%= p.getPrice() %></div>

                <p class="product-desc"><%= p.getDescription() %></p>

                <% if (outOfStockMsg) { %>
                    <div class="stock-error">Out of Stock</div>
                <% } %>

                <div class="qty-box">
                    <label><b>Quantity</b></label><br>
                    <input type="number" value="1" min="1">
                </div>

                <div class="cta-box">
                    <% if (loggedIn) { %>
                        <form action="<%=request.getContextPath()%>/add-to-cart" method="post">
                            <input type="hidden" name="id" value="<%= p.getId() %>">
                            <input type="hidden" name="qty" value="1">
                            <button type="submit"
                                    class="action-btn add-btn"
                                    <%= outOfStockMsg ? "disabled" : "" %>>
                                Add to Cart
                            </button>
                        </form>
                    <% } else { %>
                        <a href="login.jsp?msg=Please+Login"
                           class="action-btn add-btn"
                           style="display:block;text-align:center;">
                           Add to Cart
                        </a>
                    <% } %>

                    <a href="buy-now.jsp?id=<%= p.getId() %>&qty=1"
                       class="action-btn buy-btn"
                       style="display:block;text-align:center;<%= outOfStockMsg ? "pointer-events:none;opacity:0.5;" : "" %>">
                       Buy Now
                    </a>
                </div>

            </div>
        </div>
    </div>

    <div class="specs">
        <h3>Specifications</h3>
        <p><%= p.getSpecifications() %></p>
    </div>

</div>

<%@ include file="include/footer.jsp" %>