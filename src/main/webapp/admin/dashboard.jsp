
<%@ page import="dao.ProductDAO, dao.UserDAO, dao.OrderDAO" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
    
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    if (session.getAttribute("adminObj") == null) {
        response.sendRedirect("login.jsp?msg=Please login first!");
        return;
    }
%>

<%@ include file="include/header.jsp" %>
<%@ include file="include/sidebar.jsp" %>
	
<%
    ProductDAO productDao = new ProductDAO();
    UserDAO userDao = new UserDAO();
    OrderDAO orderDao = new OrderDAO();

    int productCount = productDao.getProductCount();
    int userCount = userDao.getUserCount();
    int orderCount = orderDao.getOrderCount();
    int pendingCount = orderDao.getPendingOrders();
    int deliveredCount = orderDao.getDeliveredOrders();
    int cancelCount = orderDao.getCancelledOrders();
    
%>

<style>
/* ---------- PAGE ---------- */
.dashboard {
    padding: 30px;
    background: #f8fafc;
    min-height: calc(100vh - 60px);
}

.dashboard h2 {
    font-size: 26px;
    font-weight: bold;
    margin-bottom: 25px;
}

/* ---------- GRID ---------- */
.stats-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
    gap: 20px;
}

/* ---------- CARD ---------- */
.stat-card {
    background: white;
    border-radius: 16px;
    padding: 22px;
    box-shadow: 0 12px 30px rgba(15,23,42,0.12);
    transition: 0.3s ease;
    position: relative;
    overflow: hidden;
}

.stat-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 18px 45px rgba(15,23,42,0.18);
}

/* ICON */
.stat-icon {
    font-size: 28px;
    margin-bottom: 10px;
}

/* TITLE */
.stat-title {
    font-size: 14px;
    color: #64748b;
    margin-bottom: 6px;
}

/* VALUE */
.stat-value {
    font-size: 30px;
    font-weight: bold;
}

/* COLOR VARIANTS */
.blue { border-left: 6px solid #3b82f6; }
.green { border-left: 6px solid #22c55e; }
.orange { border-left: 6px solid #f59e0b; }
.red { border-left: 6px solid #ef4444; }
.purple { border-left: 6px solid #8b5cf6; }
.cyan { border-left: 6px solid #06b6d4; }
/* MAKE CARDS CLICKABLE */
.stat-link {
    text-decoration: none;
    color: inherit;
}

.stat-link:hover .stat-card {
    transform: translateY(-6px);
}

</style>

<div class="dashboard">

    <h2>📊 Admin Dashboard</h2>

    <div class="stats-grid">

    <!-- TOTAL PRODUCTS -->
    <a href="manage-products.jsp" class="stat-link">
        <div class="stat-card blue">
            <div class="stat-icon">📦</div>
            <div class="stat-title">Total Products</div>
            <div class="stat-value"><%= productCount %></div>
        </div>
    </a>

    <!-- TOTAL USERS -->
    <a href="manage-users.jsp" class="stat-link">
        <div class="stat-card green">
            <div class="stat-icon">👤</div>
            <div class="stat-title">Total Users</div>
            <div class="stat-value"><%= userCount %></div>
        </div>
    </a>

    <!-- TOTAL ORDERS -->
    <a href="manage-orders.jsp" class="stat-link">
        <div class="stat-card orange">
            <div class="stat-icon">🧾</div>
            <div class="stat-title">Total Orders</div>
            <div class="stat-value"><%= orderCount %></div>
        </div>
    </a>

    <!-- PENDING ORDERS -->
    <a href="manage-orders.jsp?status=Pending" class="stat-link">
        <div class="stat-card cyan">
            <div class="stat-icon">⏳</div>
            <div class="stat-title">Pending Orders</div>
            <div class="stat-value"><%= pendingCount %></div>
        </div>
    </a>

    <!-- DELIVERED ORDERS -->
    <a href="manage-orders.jsp?status=Delivered" class="stat-link">
        <div class="stat-card green">
            <div class="stat-icon">✅</div>
            <div class="stat-title">Delivered Orders</div>
            <div class="stat-value"><%= deliveredCount %></div>
        </div>
    </a>

    <!-- CANCELLED ORDERS -->
    <a href="manage-orders.jsp?status=Cancelled" class="stat-link">
        <div class="stat-card red">
            <div class="stat-icon">❌</div>
            <div class="stat-title">Cancelled Orders</div>
            <div class="stat-value"><%= cancelCount %></div>
        </div>
    </a>

</div>


</div>

<%@ include file="include/footer.jsp" %>
