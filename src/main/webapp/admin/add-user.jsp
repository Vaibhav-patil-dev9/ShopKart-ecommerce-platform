<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>
<%@ include file="include/sidebar.jsp" %>

<%@ page import="dao.UserDAO, model.User" %>

<%
    // optional: if this page is reused later
%>

<style>
/* ===== ADD USER PAGE ONLY ===== */
.add-user-wrapper {
    max-width: 900px;
    margin: 0 auto;
}

.add-user-card {
    background: #ffffff;
    border-radius: 18px;
    padding: 30px;
    box-shadow: 0 12px 30px rgba(15,23,42,0.15);
}

.add-user-title {
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 6px;
    color: #0f172a;
}

.add-user-subtitle {
    color: #64748b;
    margin-bottom: 25px;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

.form-grid .full {
    grid-column: span 2;
}

.form-label {
    font-weight: 600;
    color: #334155;
    margin-bottom: 6px;
}

.form-control,
.form-select {
    border-radius: 12px;
    padding: 12px;
    border: 1px solid #cbd5f5;
}

.form-control:focus,
.form-select:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 2px rgba(37,99,235,0.15);
}

.add-user-actions {
    margin-top: 25px;
    text-align: right;
}

.btn-primary {
    background: #2563eb;
    border: none;
    padding: 12px 28px;
    border-radius: 12px;
    font-size: 16px;
}

.btn-primary:hover {
    background: #1d4ed8;
}

@media (max-width: 768px) {
    .form-grid {
        grid-template-columns: 1fr;
    }
}
/* ===== FOOTER BOTTOM FIX (PAGE-SAFE) ===== */
.content-area {
    min-height: calc(100vh - 60px - 60px); 
    /* 60px topbar + ~60px footer */
    display: flex;
    flex-direction: column;
}

.add-user-wrapper {
    flex: 1;   /* pushes footer down */
    display: flex;
    align-items: flex-start;
}

</style>

<div class="add-user-wrapper">

    <div class="add-user-card">

        <div class="add-user-title">Add New User</div>
        <div class="add-user-subtitle">
            Create a customer or admin account
        </div>

        <form action="../AddUserServlet" method="post">

            <div class="form-grid">

                <div>
                    <label class="form-label">Full Name *</label>
                    <input type="text" name="name" class="form-control"
                           placeholder="Enter full name" required>
                </div>

                <div>
                    <label class="form-label">Email *</label>
                    <input type="email" name="email" class="form-control"
                           placeholder="Enter email" required>
                </div>

                <div>
                    <label class="form-label">Password *</label>
                    <input type="password" name="password" class="form-control"
                           placeholder="Enter password" required>
                </div>

                <div>
                    <label class="form-label">Phone</label>
                    <input type="text" name="phone" class="form-control"
                           placeholder="Enter phone number">
                </div>

                <div class="full">
                    <label class="form-label">Role *</label>
                    <select name="role" class="form-select">
                        <option value="USER">Customer</option>
                        <option value="ADMIN">Admin</option>
                    </select>
                </div>

            </div>

            <div class="add-user-actions">
                <button type="submit" class="btn btn-primary">
                    Add User
                </button>
            </div>

        </form>

    </div>

</div>

<%@ include file="include/footer.jsp" %>
