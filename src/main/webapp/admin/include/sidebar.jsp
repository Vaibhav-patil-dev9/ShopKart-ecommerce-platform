<aside class="sidebar" id="sidebar">

<style>
.sidebar {
    width: 260px;
    background: #0f172a;
    min-height: calc(100vh - 60px);
    padding: 20px 0;
    transition: 0.4s ease;
}

/* SIDEBAR LINKS */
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

.sidebar h6 {
    color: #94a3b8;
    font-size: 12px;
    margin: 15px 24px 5px;
    text-transform: uppercase;
}

/* MOBILE */
@media (max-width: 900px) {
    .sidebar {
        position: fixed;
        left: -260px;
        top: 60px;
        height: calc(100vh - 60px);
        z-index: 999;
    }
    .sidebar.open {
        left: 0;
    }
}
</style>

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
<a href="<%= request.getContextPath() %>/logout" style="color:#f87171;">
    <i class="fa-solid fa-right-from-bracket"></i> Logout
</a>

</aside>

<main class="content-area" style="flex:1; padding:30px;">
