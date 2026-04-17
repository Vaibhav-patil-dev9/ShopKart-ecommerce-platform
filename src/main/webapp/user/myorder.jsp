<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="include/header.jsp" %>
<%@ page import="java.util.*, model.Order" %>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<style>
/* ---------- ORDERS PAGE ---------- */
.orders-page {
    width: 90%;
    max-width: 1100px;
    margin: 30px auto;
}

/* TITLE */
.orders-title {
    font-size: 26px;
    font-weight: bold;
    margin-bottom: 20px;
}

/* BACK BUTTON */
.back-btn {
    background: transparent;
    border: 1px solid #334155;
    padding: 6px 14px;
    border-radius: 6px;
    cursor: pointer;
    color: #334155;
    margin-bottom: 15px;
}

.back-btn:hover {
    background-color: #e2e8f0;
}

/* EMPTY */
.no-orders {
    text-align: center;
    color: #64748b;
    font-size: 18px;
    padding: 40px;
    background: #f8fafc;
    border-radius: 12px;
}

/* ORDER CARD */
.order-card {
    background: #ffffff;
    border-radius: 14px;
    padding: 18px;
    margin-bottom: 18px;
    box-shadow: 0 8px 20px rgba(15,23,42,0.12);
}

/* HEADER */
.order-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid #e5e7eb;
    padding-bottom: 10px;
    margin-bottom: 10px;
}

.order-id {
    font-weight: bold;
    font-size: 16px;
}

.order-date {
    color: #64748b;
    font-size: 14px;
}

/* BODY */
.order-body {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
    gap: 12px;
    margin-top: 12px;
    font-size: 14px;
}

/* LABEL */
.label {
    color: #64748b;
    font-size: 13px;
}

/* VALUE */
.value {
    font-weight: 600;
}

/* STATUS BADGE */
.status {
    padding: 4px 10px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: bold;
    display: inline-block;
}

.status.Pending {
    background: #fde68a;
    color: #92400e;
}

.status.Delivered {
    background: #bbf7d0;
    color: #166534;
}

.status.Cancelled {
    background: #fecaca;
    color: #991b1b;
}

.status.Other {
    background: #dbeafe;
    color: #1e40af;
}
</style>

<div class="orders-page">

    <button class="back-btn" onclick="window.history.back();">
        ← Back
    </button>

    <div class="orders-title">📦 My Orders</div>

<%
    if (orders == null || orders.isEmpty()) {
%>
    <div class="no-orders">
        You have not placed any orders yet.
    </div>
<%
    } else {
        for (Order o : orders) {
            String status = o.getStatus();
            String statusClass =
                status.equalsIgnoreCase("Pending") ? "Pending" :
                status.equalsIgnoreCase("Delivered") ? "Delivered" :
                status.equalsIgnoreCase("Cancelled") ? "Cancelled" :
                "Other";
%>

    <div class="order-card">

        <div class="order-header">
            <div class="order-id">Order #<%= o.getId() %></div>
            <div class="order-date">
                <%= new java.text.SimpleDateFormat("dd MMM yyyy")
                        .format(o.getOrderDate()) %>
            </div>
        </div>

        <div class="order-body">
            <div>
                <div class="label">Total Amount</div>
                <div class="value">₹ <%= o.getTotalAmount() %></div>
            </div>

            <div>
                <div class="label">Status</div>
                <div class="status <%= statusClass %>">
                    <%= o.getStatus() %>
                </div>
            </div>

            <div>
                <div class="label">Payment</div>
                <div class="value"><%= o.getPaymentMethod() %></div>
            </div>

            <div>
                <div class="label">Delivery Address</div>
                <div class="value"><%= o.getAddress() %></div>
            </div>
        </div>

    </div>

<%
        }
    }
%>

</div>

<%@ include file="include/footer.jsp" %>
