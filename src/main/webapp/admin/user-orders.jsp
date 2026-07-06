<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.tap.model.Order" %>

<%
List<Order> orders = (List<Order>)request.getAttribute("orders");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Orders History | Admin Dashboard</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
/* --- 1. SITE CANVAS ARCHITECTURE --- */
body {
    background: var(--bg);
    color: var(--text, #ffffff);
    font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    padding: 0;
    margin: 0;
}

.container {
    max-width: 1000px;
    margin: 0 auto;
    padding: 120px 30px 60px; /* Aligns comfortably with admin-header.jsp */
    box-sizing: border-box;
}

/* --- 2. TYPOGRAPHY HEADERS SECTION --- */
.header-navigation-strip {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: 35px;
    gap: 20px;
    flex-wrap: wrap;
}

.title-group {
    display: flex;
    flex-direction: column;
}

.title {
    font-size: 36px;
    font-weight: 800;
    letter-spacing: -0.5px;
    margin: 0;
}

.subtitle {
    color: var(--text-muted);
    font-size: 14px;
    margin-top: 6px;
    font-weight: 500;
}

/* --- 3. PREMIUM MINIMALIST CARD STRUCTURAL GRID --- */
.orders-stack {
    display: flex;
    flex-direction: column;
    gap: 20px;
    margin-bottom: 35px;
}

.order-card {
    background: var(--card);
    border: 1px solid var(--border);
    padding: 24px;
    border-radius: 20px;
    display: flex;
    flex-direction: column;
    gap: 20px;
    transition: transform 0.2s ease, background-color 0.2s ease;
}

.order-card:hover {
    transform: translateY(-2px);
    background: var(--card-light);
}

/* Card Top Bar Elements Split */
.card-top-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid var(--border);
    padding-bottom: 16px;
}

.order-id {
    font-size: 20px;
    font-weight: 700;
    color: var(--text);
    letter-spacing: -0.2px;
}

/* Metadata Parameters Grid Box Layout */
.metadata-matrix {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 16px;
}

.info-item {
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.label-txt {
    font-size: 11px;
    font-weight: 700;
    color: var(--text-muted);
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.value-txt {
    font-size: 14.5px;
    font-weight: 600;
    color: var(--text);
}

.value-txt.highlight {
    text-transform: uppercase;
}

/* Base Financial Display Metrics row */
.card-bottom-row {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    padding-top: 4px;
}

.total-block {
    display: flex;
    flex-direction: column;
}

.total {
    font-size: 24px;
    color: var(--primary); /* Keeps cohesive brand asset injection rules */
    font-weight: 800;
    letter-spacing: -0.2px;
}

/* --- 4. DYNAMIC SYSTEM STATUS BADGES --- */
.status-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 6px 14px;
    border-radius: 30px;
    font-size: 12.5px;
    font-weight: 700;
    letter-spacing: 0.3px;
}

.status-dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: currentColor;
}

/* Status Matrix Color Maps */
.status-badge.pending, .status-badge.placed { background: rgba(245, 158, 11, 0.12); color: #f59e0b; }
.status-badge.preparing, .status-badge.processing { background: rgba(59, 130, 246, 0.12); color: #3b82f6; }
.status-badge.delivered, .status-badge.completed { background: rgba(34, 197, 94, 0.12); color: #22c55e; }
.status-badge.cancelled, .status-badge.failed { background: rgba(239, 68, 68, 0.12); color: #ef4444; }

/* --- 5. INTERACTIVE BUTTON INTERFACES --- */
.back-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 11px 20px;
    border-radius: 12px;
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid var(--border);
    color: var(--text);
    text-decoration: none;
    font-size: 14px;
    font-weight: 700;
    transition: all 0.2s ease;
}

.back-btn:hover {
    background: rgba(255, 255, 255, 0.08);
    color: var(--text);
    transform: translateX(-2px);
}

.back-icon {
    width: 16px;
    height: 16px;
    color: inherit;
}

/* --- 6. ZERO SPACE EMPTY FALLBACK STATES --- */
.empty-history-box {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    padding: 60px 24px;
    text-align: center;
    margin-bottom: 35px;
}

.empty-graphic {
    font-size: 48px;
    margin-bottom: 16px;
}

.empty-history-box h2 {
    font-size: 22px;
    font-weight: 800;
    margin: 0 0 8px 0;
}

.empty-history-box p {
    color: var(--text-muted);
    font-size: 14.5px;
    margin: 0;
}

/* --- 7. FLUID BROADCAST ACCORDION BREAKPOINTS --- */
@media(max-width: 600px){
    .container { padding: 100px 20px 40px; }
    .title { font-size: 30px; }
    .card-top-row { flex-direction: column; align-items: flex-start; gap: 12px; }
    .metadata-matrix { grid-template-columns: 1fr; gap: 12px; }
}
</style>

</head>

<body>

<jsp:include page="admin-header.jsp"/>

<main class="container">

    <header class="header-navigation-strip">
        <div class="title-group">
            <h1 class="title">Customer Orders</h1>
            <p class="subtitle">Comprehensive list of user purchase tickets, system checkouts, and transactional entries.</p>
        </div>
        
        <a class="back-btn" href="<%=request.getContextPath()%>/admin/users">
            <svg class="back-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="19" y1="12" x2="5" y2="12"></line><polyline points="12 19 5 12 12 5"></polyline></svg>
            <span>Back to Users</span>
        </a>
    </header>

    <%
    if(orders != null && !orders.isEmpty()){
    %>
        <div class="orders-stack">
        <% 
        
        java.util.List<Order> reversedOrders = new java.util.ArrayList<>(orders);
        java.util.Collections.reverse(reversedOrders);
        for(Order order : reversedOrders){
            String statusClass = order.getStatus() != null ? order.getStatus().name().toLowerCase() : "pending";
        %>
            <article class="order-card">
                
                <div class="card-top-row">
                    <span class="order-id">Order #<%= order.getOrderId() %></span>
                    
                    <span class="status-badge <%= statusClass %>">
                        <span class="status-dot"></span>
                        <%= order.getStatus() %>
                    </span>
                </div>

                <div class="metadata-matrix">
                    <div class="info-item">
                        <span class="label-txt">Transaction Date</span>
                        <time class="value-txt"><%= order.getOrderDate() %></time>
                    </div>

                    <div class="info-item">
                        <span class="label-txt">Payment Mechanics</span>
                        <span class="value-txt highlight"><%= order.getPaymentMethod() %></span>
                    </div>
                </div>

                <div class="card-bottom-row">
                    <div class="total-block">
                        <span class="label-txt">Grand Total</span>
                        <div class="total">₹<%= String.format("%.2f", order.getTotalAmount()) %></div>
                    </div>
                </div>

            </article>
        <% 
        } 
        %>
        </div>
    <%
    } else {
    %>
        <div class="empty-history-box">
            <div class="empty-graphic">📦</div>
            <h2>No Orders Found</h2>
            <p>This user has not established any checkout transactions or historical order logs within the system.</p>
        </div>
    <%
    }
    %>

</main>

</body>
</html>