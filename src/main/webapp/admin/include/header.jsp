<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Panel</title>

<!-- Icons -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: Arial, sans-serif;
    background: #f8fafc;
    overflow-x: hidden;
}

/* ---------- TOP BAR ---------- */
.topbar {
    height: 60px;
    background: linear-gradient(90deg, #1e293b, #0f172a);
    color: #fff;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 20px;
    position: fixed;
    width: 100%;
    top: 0;
    z-index: 1000;
}

.topbar .logo {
    font-size: 20px;
    font-weight: bold;
}

.menu-btn {
    font-size: 20px;
    cursor: pointer;
    display: none;
}

/* ---------- LAYOUT ---------- */
.admin-layout {
    display: flex;
    margin-top: 60px;
}

/* ---------- RESPONSIVE ---------- */
@media (max-width: 900px) {
    .menu-btn {
        display: block;
    }
}
</style>

<script>
function toggleSidebar() {
    document.getElementById("sidebar").classList.toggle("open");
}
</script>

</head>

<body>

<!-- TOP BAR -->
<div class="topbar">
    <div class="logo">🛠 Admin Panel</div>
    <div class="menu-btn" onclick="toggleSidebar()">
        <i class="fa-solid fa-bars"></i>
    </div>
</div>

<div class="admin-layout">
