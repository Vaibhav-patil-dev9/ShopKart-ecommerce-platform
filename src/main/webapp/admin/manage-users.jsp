<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, dao.UserDAO, model.User" %>

<%@ include file="include/header.jsp"%>
<%@ include file="include/sidebar.jsp"%>

<%
    UserDAO dao = new UserDAO();
    List<User> users = dao.getAllUsers();
%>

<style>
/* ===== MAIN CONTENT ===== */
.main-content {
    padding: 32px;
    min-height: 100vh;
    background: #f1f5f9;
}

/* ===== PAGE HEADER ===== */
.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 22px;
}

.page-header h2 {
    font-size: 26px;
    font-weight: 700;
    color: #0f172a;
}

/* ===== CARD CONTAINER ===== */
.card {
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 15px 40px rgba(15,23,42,0.12);
    padding: 20px;
}

/* ===== TABLE ===== */
.table-wrap {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 900px;
}

thead {
    background: linear-gradient(90deg, #0f172a, #1e293b);
}

thead th {
    color: #ffffff;
    padding: 14px 12px;
    text-align: left;
    font-size: 14px;
}

tbody td {
    padding: 14px 12px;
    font-size: 14px;
    color: #334155;
    border-bottom: 1px solid #e2e8f0;
}

tbody tr:hover {
    background: #f8fafc;
}

/* ===== STATUS ===== */
.status {
    padding: 6px 14px;
    border-radius: 999px;
    font-size: 12px;
    font-weight: 600;
}

.status.active {
    background: #dcfce7;
    color: #166534;
}

.status.inactive {
    background: #fee2e2;
    color: #991b1b;
}

/* ===== ACTIONS ===== */
.actions {
    display: flex;
    gap: 10px;
}

.btn {
    padding: 7px 14px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
    color: #fff;
}

.btn-edit { background: #facc15; color: #000; }
.btn-toggle { background: #64748b; }
.btn-delete { background: #ef4444; }

/* ===== RESPONSIVE ===== */
@media (max-width: 768px) {
    .main-content {
        padding: 16px;
    }
}
</style>

<div class="main-content">

    <div class="page-header">
        <h2>Manage Users</h2>
    </div>

    <div class="card">
        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Role</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>
                <% for(User u : users) {
                    boolean active = "Active".equalsIgnoreCase(u.getStatus());
                %>
                    <tr>
                        <td><%= u.getName() %></td>
                        <td><%= u.getEmail() %></td>
                        <td><%= u.getPhone() %></td>
                        <td><%= u.getRole() %></td>

                        <td>
                            <span class="status <%= active ? "active" : "inactive" %>">
                                <%= active ? "Active" : "Inactive" %>
                            </span>
                        </td>

                        <td>
                            <div class="actions">
                                <a href="edit-user.jsp?id=<%=u.getId()%>" class="btn btn-edit">
                                    Edit
                                </a>

                                <a href="../ToggleUserStatus?id=<%=u.getId()%>&status=<%= active ? "Blocked" : "Active" %>"
                                   class="btn btn-toggle">
                                    <%= active ? "Block" : "Activate" %>
                                </a>

                                <a href="../DeleteUser?id=<%=u.getId()%>"
                                   onclick="return confirm('Delete user?');"
                                   class="btn btn-delete">
                                    Delete
                                </a>
                            </div>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>

</div>

<%@ include file="include/footer.jsp"%>
