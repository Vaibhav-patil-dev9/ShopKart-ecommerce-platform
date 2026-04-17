<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="include/header.jsp" %>

<style>
/* ===== PAGE BACKGROUND ===== */
.register-page {
    min-height: calc(100vh - 120px);
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #0f172a, #1e293b);
    padding: 20px;
}

/* ===== CARD ===== */
.register-card {
    width: 100%;
    max-width: 480px;
    background: #ffffff;
    border-radius: 18px;
    padding: 32px 28px;
    box-shadow: 0 25px 60px rgba(15,23,42,0.35);
}

/* ===== TITLE ===== */
.register-title {
    text-align: center;
    font-size: 24px;
    font-weight: 700;
    color: #0f172a;
    margin-bottom: 18px;
}

/* ===== MESSAGE ===== */
.register-alert {
    background: #e0f2fe;
    color: #075985;
    padding: 10px;
    border-radius: 8px;
    font-size: 14px;
    text-align: center;
    margin-bottom: 16px;
}

/* ===== FORM ===== */
.form-group {
    margin-bottom: 14px;
}

.form-group label {
    display: block;
    font-size: 14px;
    font-weight: 600;
    color: #334155;
    margin-bottom: 6px;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 12px 14px;
    border-radius: 10px;
    border: 1px solid #cbd5f5;
    font-size: 15px;
    outline: none;
    transition: 0.2s ease;
    resize: none;
}

.form-group input:focus,
.form-group textarea:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37,99,235,0.15);
}

/* ===== BUTTON ===== */
.register-btn {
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
    margin-top: 8px;
}

.register-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 10px 20px rgba(37,99,235,0.4);
}

/* ===== FOOTER ===== */
.register-footer {
    text-align: center;
    margin-top: 18px;
    font-size: 14px;
    color: #475569;
}

.register-footer a {
    color: #2563eb;
    font-weight: 600;
    text-decoration: none;
}

.register-footer a:hover {
    text-decoration: underline;
}
</style>

<div class="register-page">

    <div class="register-card">

        <div class="register-title">Create Account</div>

        <!-- MESSAGE -->
        <%
            String msg = request.getParameter("msg");
            if(msg != null){
        %>
            <div class="register-alert"><%= msg %></div>
        <% } %>

        <!-- FORM (LOGIC UNCHANGED) -->
        <form action="${pageContext.request.contextPath}/RegisterServlet" method="post">

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" required placeholder="Enter full name">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required placeholder="Enter email">
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required placeholder="Create password">
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone" required placeholder="Enter phone number">
            </div>

            <div class="form-group">
                <label>Address (Optional)</label>
                <textarea name="address" rows="2" placeholder="Enter address"></textarea>
            </div>

            <button type="submit" class="register-btn">
                Register
            </button>

        </form>

        <div class="register-footer">
            Already have an account?
            <a href="login.jsp">Login here</a>
        </div>

    </div>

</div>

<%@ include file="include/footer.jsp" %>
