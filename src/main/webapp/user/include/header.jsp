<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    Integer userId = (Integer) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopKart+</title>

<!-- Font Awesome Icons -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    padding-top: 70px;
}

/* ---------- HEADER ---------- */
.header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    z-index: 1000;

    background: linear-gradient(90deg, #1e293b, #0f172a);
    color: white;
    padding: 10px 30px;

    display: flex;
    justify-content: space-between;
    align-items: center;

    box-shadow: 0 2px 10px rgba(0,0,0,0.25);
}

/* LOGO */
.logo a {
    color: white;
    text-decoration: none;
    font-size: 24px;
    font-weight: bold;
    margin-left:80px;
}

/* RIGHT NAV */
.nav-right {
    display: flex;
    align-items: center;
    gap: 20px;
    margin-right:70px;
}

/* LINKS */
.nav-link {
    color: #e5e7eb;
    text-decoration: none;
    font-size: 16px;
}

.nav-link:hover {
    color: #ffffff;
}

/* CART */
.cart-btn {
    background-color: #e5e7eb;
    color: #0f172a;
    padding: 8px 16px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
}

.cart-btn:hover {
    background-color: #cbd5f5;
}

/* ---------- DROPDOWN (CLICK BASED) ---------- */
.dropdown {
    position: relative;
}

/* HIDDEN CHECKBOX */
.dropdown-toggle {
    display: none;
}

/* BUTTON */
.dropbtn {
    background: transparent;
    color: #e5e7eb;
    border: 1px solid #334155;
    padding: 8px 16px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 15px;
    user-select: none;
}

.dropbtn:hover {
    background-color: #1e293b;
    color: white;
}

/* MENU */
.dropdown-content {
    display: none;
    position: absolute;
    right: 0;
    top: calc(100% + 6px);
    min-width: 220px;

    background-color: #0f172a;
    border: 1px solid #1e293b;
    border-radius: 8px;

    box-shadow: 0 10px 25px rgba(0,0,0,0.4);
    z-index: 3000;
}

/* SHOW ON CLICK */
.dropdown-toggle:checked + .dropbtn + .dropdown-content {
    display: block;
}

/* LINKS */
.dropdown-content a {
    color: #e5e7eb;
    padding: 12px 16px;
    text-decoration: none;
    display: flex;
    gap: 10px;
    font-size: 14px;
}

.dropdown-content a:hover {
    background-color: #1e293b;
    color: white;
}

.dropdown-content a.danger {
    color: #f87171;
}
</style>
</head>

<body>

<!-- HEADER -->
<div class="header">

    <!-- LOGO -->
    <div class="logo">
        <a href="${pageContext.request.contextPath}/user/index.jsp">
            <i class="fa-solid fa-shop"></i> ShopKart+
        </a>
    </div>

    <!-- NAV RIGHT -->
    <div class="nav-right">

        <a href="${pageContext.request.contextPath}/user/index.jsp" class="nav-link">
            Home
        </a>

        <% if (userId == null) { %>

        <!-- NOT LOGGED IN -->
        <div class="dropdown">
            <input type="checkbox" id="accountToggle" class="dropdown-toggle">

            <label for="accountToggle" class="dropbtn">
                <i class="fa-solid fa-user"></i> Account
            </label>

            <div class="dropdown-content">
                <a href="${pageContext.request.contextPath}/user/login.jsp">
                    <i class="fa-solid fa-right-to-bracket"></i> Login
                </a>
                <a href="${pageContext.request.contextPath}/user/register.jsp">
                    <i class="fa-solid fa-user-plus"></i> Register
                </a>
            </div>
        </div>

        <% } else { %>

        <!-- LOGGED IN -->
        <a href="${pageContext.request.contextPath}/user/cart.jsp" class="cart-btn">
            <i class="fa-solid fa-cart-shopping"></i> Cart
        </a>

        <div class="dropdown">
            <input type="checkbox" id="userToggle" class="dropdown-toggle">

            <label for="userToggle" class="dropbtn">
                <i class="fa-solid fa-user-circle"></i> <%= userName %>
            </label>

            <div class="dropdown-content">
                <a href="${pageContext.request.contextPath}/user/myorders">
                    <i class="fa-solid fa-box"></i> My Orders
                </a>
                <a href="${pageContext.request.contextPath}/userlogout" class="danger">
                    <i class="fa-solid fa-right-from-bracket"></i> Logout
                </a>
            </div>
        </div>

        <% } %>

    </div>
</div>

</body>
</html>
