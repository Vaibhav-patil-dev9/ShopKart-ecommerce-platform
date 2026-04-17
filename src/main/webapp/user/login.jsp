<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>

<style>
/* ===== PAGE BACKGROUND ===== */
.login-page {
    min-height: calc(100vh - 120px);
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #0f172a, #1e293b);
    padding: 20px;
}

/* ===== LOGIN CARD ===== */
.login-card {
    width: 100%;
    max-width: 420px;
    background: #ffffff;
    border-radius: 18px;
    padding: 32px 28px;
    box-shadow: 0 25px 60px rgba(15,23,42,0.35);
}

/* ===== TITLE ===== */
.login-title {
    text-align: center;
    font-size: 24px;
    font-weight: 700;
    color: #0f172a;
    margin-bottom: 20px;
}

/* ===== MESSAGE ===== */
.login-alert {
    background: #fee2e2;
    color: #991b1b;
    padding: 10px;
    border-radius: 8px;
    font-size: 14px;
    text-align: center;
    margin-bottom: 16px;
}

/* ===== FORM ===== */
.form-group {
    margin-bottom: 16px;
}

.form-group label {
    display: block;
    font-size: 14px;
    font-weight: 600;
    color: #334155;
    margin-bottom: 6px;
}

.form-group input {
    width: 100%;
    padding: 12px 14px;
    border-radius: 10px;
    border: 1px solid #cbd5f5;
    font-size: 15px;
    outline: none;
    transition: 0.2s ease;
}

.form-group input:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37,99,235,0.15);
}

/* ===== BUTTON ===== */
.login-btn {
    width: 100%;
    padding: 12px;
    background: linear-gradient(90deg, #2563eb, #1d4ed8);
    border: none;
    border-radius: 12px;
    font-size: 16px;
    font-weight: 600;
    color: white;
    cursor: pointer;
    transition: 0.2s ease;
}

.login-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 10px 20px rgba(37,99,235,0.4);
}

/* ===== FOOTER TEXT ===== */
.login-footer {
    text-align: center;
    margin-top: 18px;
    font-size: 14px;
    color: #475569;
}

.login-footer a {
    color: #2563eb;
    font-weight: 600;
    text-decoration: none;
}

.login-footer a:hover {
    text-decoration: underline;
}
</style>

<div class="login-page">

    <div class="login-card">

        <div class="login-title">User Login</div>

       
        <%
            String msg = request.getParameter("msg");
            if(msg != null){
        %>
            <div class="login-alert"><%= msg %></div>
        <% } %>

      
        <form action="${pageContext.request.contextPath}/login" method="post">

            <div class="form-group">
                <label>Email</label>
                <input type="email"
                       name="email"
                       required
                       placeholder="Enter your email">
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password"
                       name="password"
                       required
                       placeholder="Enter your password">
            </div>

            <button type="submit" class="login-btn">
                Login
            </button>

        </form>

        <div class="login-footer">
            Don’t have an account?
            <a href="register.jsp">Register here</a>
        </div>

    </div>

</div>

<%@ include file="include/footer.jsp" %>
