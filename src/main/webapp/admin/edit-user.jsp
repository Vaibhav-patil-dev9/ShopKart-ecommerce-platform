<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.UserDAO, model.User" %>

<%@ include file="include/header.jsp" %>
<%@ include file="include/sidebar.jsp" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    UserDAO dao = new UserDAO();
    User u = dao.getUserById(id);
%>

<style>
/* ===== INNER PAGE WRAPPER (IMPORTANT FIX) ===== */
.page-inner {
    min-height: calc(100vh - 140px); /* header + footer space */
    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding: 40px 20px;
    background: #f1f5f9;
}

/* ===== CARD ===== */
.edit-card {
    width: 100%;
    max-width: 520px;
    background: #ffffff;
    border-radius: 16px;
    padding: 32px;
    box-shadow: 0 15px 35px rgba(15,23,42,0.15);
}

/* ===== TITLE ===== */
.edit-card h3 {
    text-align: center;
    margin-bottom: 28px;
    color: #0f172a;
}

/* ===== FORM ROW ===== */
.form-row {
    display: flex;
    align-items: center;
    margin-bottom: 18px;
}

/* ===== LABEL ===== */
.form-label {
    width: 90px;
    font-weight: 600;
    color: #334155;
}

/* ===== INPUTS ===== */
.form-control,
.form-select {
    flex: 1;
    padding: 10px 14px;
    border-radius: 10px;
    border: 1px solid #cbd5f5;
}

.form-control:focus,
.form-select:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 2px rgba(37,99,235,0.15);
    outline: none;
}

/* ===== BUTTONS ===== */
.btn-area {
    margin-top: 25px;
    text-align: center;
}

.btn-primary {
    background: #2563eb;
    border: none;
    padding: 10px 26px;
    border-radius: 10px;
}

.btn-primary:hover {
    background: #1d4ed8;
}

.btn-secondary {
    margin-left: 16px;
    text-decoration: none;
    color: #2563eb;
    font-weight: 500;
}

/* ===== MOBILE ===== */
@media (max-width: 768px) {
    .form-row {
        flex-direction: column;
        align-items: flex-start;
    }
    .form-label {
        margin-bottom: 6px;
    }
}
</style>


<div class="page-inner">

    <div class="edit-card">
        <h3>Edit User</h3>

        <form action="../UpdateUserServlet" method="post">
            <input type="hidden" name="id" value="<%=u.getId()%>">

            <div class="form-row">
                <label class="form-label">Name</label>
                <input type="text" name="name" class="form-control"
                       value="<%=u.getName()%>" required>
            </div>

            <div class="form-row">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control"
                       value="<%=u.getEmail()%>" required>
            </div>

            <div class="form-row">
                <label class="form-label">Phone</label>
                <input type="text" name="phone" class="form-control"
                       value="<%=u.getPhone()%>" required>
            </div>

            <div class="form-row">
                <label class="form-label">Role</label>
                <select name="role" class="form-select">
                    <option value="USER" <%=u.getRole().equals("USER")?"selected":""%>>USER</option>
                    <option value="ADMIN" <%=u.getRole().equals("ADMIN")?"selected":""%>>ADMIN</option>
                </select>
            </div>

            <div class="btn-area">
                <button type="submit" class="btn btn-primary">Update User</button>
                <a href="manage-users.jsp" class="btn-secondary">Back</a>
            </div>
        </form>
    </div>

</div>

<%@ include file="include/footer.jsp" %>
