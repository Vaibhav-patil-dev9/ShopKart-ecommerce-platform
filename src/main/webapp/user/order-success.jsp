<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ include file="include/header.jsp" %>

<style>
.success-page {
    width: 90%;
    max-width: 700px;
    margin: 80px auto;
}

.success-box {
    background: #ffffff;
    border-radius: 16px;
    padding: 40px;
    text-align: center;
    box-shadow: 0 12px 30px rgba(15,23,42,0.15);
}

.success-icon {
    width: 64px;
    height: 64px;
    margin: 0 auto 16px;
    border-radius: 50%;
    background: #22c55e;
    color: #fff;
    font-size: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.success-title {
    font-size: 24px;
    font-weight: 700;
    margin-bottom: 8px;
    color: #0f172a;
}

.success-msg {
    font-size: 15px;
    color: #64748b;
    margin-bottom: 30px;
}

.actions {
    display: flex;
    justify-content: center;
    gap: 16px;
    flex-wrap: wrap;
}

.primary-btn {
    padding: 12px 24px;
    background: #3b82f6;
    color: #fff;
    border-radius: 10px;
    text-decoration: none;
    font-weight: 600;
}

.primary-btn:hover {
    background: #2563eb;
}

.secondary-btn {
    padding: 12px 24px;
    border: 1px solid #334155;
    border-radius: 10px;
    text-decoration: none;
    color: #0f172a;
}
</style>

<div class="success-page">
    <div class="success-box">

        <div class="success-icon">✓</div>

        <div class="success-title">Order Placed Successfully</div>

        <div class="success-msg">
            Thank you for shopping with us.  
            Your order has been confirmed.
        </div>

        <div class="actions">
            <a href="<%=request.getContextPath()%>/user/myorders"
               class="primary-btn">
                View My Orders
            </a>

            <a href="<%=request.getContextPath()%>/user/index.jsp"
               class="secondary-btn">
                Continue Shopping
            </a>
        </div>

    </div>
</div>

<%@ include file="include/footer.jsp" %>
