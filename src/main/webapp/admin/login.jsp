<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <style>
        /* ---------- PAGE ---------- */
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #1e293b, #0f172a);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* ---------- LOGIN CARD ---------- */
        .login-box {
            background: #ffffff;
            width: 100%;
            max-width: 380px;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.35);
        }

        /* TITLE */
        .title {
            font-size: 24px;
            font-weight: bold;
            text-align: center;
            margin-bottom: 6px;
        }

        .subtitle {
            text-align: center;
            font-size: 14px;
            color: #64748b;
            margin-bottom: 22px;
        }

        /* MESSAGE */
        .msg {
            padding: 10px;
            border-radius: 8px;
            font-size: 14px;
            margin-bottom: 15px;
            text-align: center;
        }

        .msg.success {
            background: #dcfce7;
            color: #166534;
        }

        .msg.error {
            background: #fee2e2;
            color: #991b1b;
        }

        /* FORM */
        label {
            font-weight: 600;
            font-size: 14px;
            margin-bottom: 6px;
            display: block;
        }

        input {
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            border: 1px solid #cbd5f5;
            font-size: 14px;
            outline: none;
            margin-bottom: 16px;
        }

        input:focus {
            border-color: #3b82f6;
            box-shadow: 0 0 0 2px rgba(59,130,246,0.15);
        }

        /* BUTTON */
        .btn-login {
            width: 100%;
            padding: 14px;
            background: #3b82f6;
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-login:hover {
            background: #2563eb;
        }
    </style>
</head>

<body>

<div class="login-box">

    <div class="title">Admin Login</div>
    <div class="subtitle">Sign in to manage the store</div>

    <!-- SUCCESS MESSAGE -->
    <%
        String success = request.getParameter("success");
        if (success != null) {
    %>
        <div class="msg success"><%= success %></div>
    <% } %>

    <!-- ERROR MESSAGE -->
    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="msg error"><%= error %></div>
    <% } %>

    <form action="${pageContext.request.contextPath}/AdminLoginServlet"
          method="post">

        <label>Username</label>
        <input type="text" name="username" placeholder="Enter admin username" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter password" required>

        <button type="submit" class="btn-login">
            Login
        </button>
    </form>

</div>

</body>
</html>
