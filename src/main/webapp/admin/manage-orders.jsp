<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="dao.OrderDAO" %>
<%@ page import="model.Order" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>

<!-- Font Awesome -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
/* ===== RESET ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}
body {
    font-family: Arial, sans-serif;
    background: #f1f5f9;
}

/* ===== LAYOUT ===== */
.wrapper {
    display: flex;
}

/* ===== SIDEBAR ===== */
.sidebar {
    width: 260px;
    background: #0f172a;
    min-height: 100vh;
    padding: 20px 0;
}

.sidebar h6 {
    color: #94a3b8;
    font-size: 12px;
    margin: 18px 24px 6px;
    text-transform: uppercase;
}

.sidebar a {
    display: flex;
    align-items: center;
    gap: 12px;
    color: #e5e7eb;
    text-decoration: none;
    padding: 12px 24px;
    font-size: 15px;
}

.sidebar a:hover {
    background: #1e293b;
    color: #fff;
}

/* ===== CONTENT ===== */
.content-area {
    flex: 1;
    padding: 30px;
    background: #f8fafc;
}

/* ===== PAGE HEAD ===== */
.page-head {
    margin-bottom: 20px;
}
.page-head h2 {
    font-size: 26px;
    font-weight: 700;
    color: #0f172a;
}

/* ===== GRID ===== */
.order-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr); /* 🔥 FIXED 3 PER ROW */
    gap: 20px;
}


/* ===== ORDER CARD ===== */
.order-card {
    background: #fff;
    border-radius: 14px;
    padding: 18px;
    box-shadow: 0 10px 25px rgba(15,23,42,0.15);
}

.order-top {
    display: flex;
    justify-content: space-between;
    margin-bottom: 10px;
}
.order-id {
    font-weight: bold;
}
.badge {
    padding: 4px 10px;
    border-radius: 20px;
    font-size: 12px;
}
.pending { background: #fde68a; color: #92400e; }
.delivered { background: #bbf7d0; color: #166534; }
.cancelled { background: #fecaca; color: #991b1b; }

.price {
    color: #2563eb;
    font-weight: bold;
    margin: 6px 0;
}

/* ===== BUTTONS ===== */
select {
    width: 100%;
    padding: 8px;
    margin-top: 8px;
    border-radius: 6px;
}
button {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: none;
    cursor: pointer;
    margin-top: 8px;
}
.update {
    background: #22c55e;
    color: white;
}
.delete {
    background: #ef4444;
    color: white;
}

/* ===== MOBILE ===== */
@media(max-width: 900px) {
    .wrapper {
        flex-direction: column;
    }
    .sidebar {
        width: 100%;
        min-height: auto;
    }
}
</style>
</head>

<body>

<%
    OrderDAO dao = new OrderDAO();
    List<Order> orders = dao.getAllOrders();
%>

<div class="wrapper">

  
    <aside class="sidebar">
        <h6>Main</h6>
        <a href="dashboard.jsp"><i class="fa-solid fa-chart-line"></i> Dashboard</a>

        <h6>Products</h6>
        <a href="add-product.jsp"><i class="fa-solid fa-plus"></i> Add Product</a>
        <a href="manage-products.jsp"><i class="fa-solid fa-box"></i> Manage Products</a>

        <h6>Users</h6>
        <!-- <a href="add-user.jsp"><i class="fa-solid fa-user-plus"></i> Add User</a> -->
        <a href="manage-users.jsp"><i class="fa-solid fa-users"></i> Manage Users</a>

        <h6>Orders</h6>
        <a href="manage-orders.jsp"><i class="fa-solid fa-cart-shopping"></i> Manage Orders</a>

        <h6>Account</h6>
        <a href="<%=request.getContextPath()%>/logout" style="color:#f87171;">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </aside>

    <!-- ===== CONTENT ===== -->
    <main class="content-area">

        <div class="page-head">
            <h2>Manage Orders</h2>
        </div>

        <div class="order-grid">
        <% for(Order o : orders) { %>
            <div class="order-card">

                <div class="order-top">
                    <div class="order-id">#<%=o.getId()%></div>
                    <span class="badge <%=o.getStatus().toLowerCase()%>">
                        <%=o.getStatus()%>
                    </span>
                </div>

                <p><b>User:</b> <%=o.getUserName()%></p>
                <p><b>Items:</b> <%=o.getItemCount()%></p>
                <p class="price">₹ <%=o.getTotalAmount()%></p>
                <p style="color:#64748b;"><%=o.getOrderDate()%></p>

                <form action="../UpdateOrderStatus" method="post">
                    <input type="hidden" name="id" value="<%=o.getId()%>">
                    <select name="status">
                        <option <%=o.getStatus().equals("Pending")?"selected":""%>>Pending</option>
                        <option <%=o.getStatus().equals("Packing")?"selected":""%>>Packing</option>
                        <option <%=o.getStatus().equals("Shipped")?"selected":""%>>Shipped</option>
                        <option <%=o.getStatus().equals("Delivered")?"selected":""%>>Delivered</option>
                        <option <%=o.getStatus().equals("Cancelled")?"selected":""%>>Cancelled</option>
                    </select>
                    <button class="update">Update Status</button>
                </form>

                <% if(!o.getStatus().equals("Delivered")) { %>
                <form action="<%=request.getContextPath()%>/DeleteOrder" method="post"
      				onsubmit="return confirm('Delete this order?')">
    				<input type="hidden" name="id" value="<%=o.getId()%>">
    				<button class="delete">Delete Order</button>
				</form>

                <% } %>

            </div>
        <% } %>
        </div>

    </main>

</div>

</body>
</html>
