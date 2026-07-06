<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.User"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Order"%>

<%
User agent = (User) session.getAttribute("deliveryAgent");

/* Null Session Safeguard: Redirects to login if session has expired */
if(agent == null) {
    response.sendRedirect(request.getContextPath() + "/views/login.jsp");
    return;
}

List<Order> orders = (List<Order>)request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Delivery Dashboard</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
body {
    background: var(--bg);
    color: white;
    margin: 0;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    padding-top: 80px;
}

.container {
    width: 90%;
    max-width: 1200px;
    margin: auto;
    padding: 40px 0;
    animation: fadeIn 0.4s ease-out;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
}

.profile-greeting-wrapper {
    display: flex;
    align-items: center;
    gap: 16px;
    margin-bottom: 35px;
}

.profile-avatar-badge {
    width: 56px;
    height: 56px;
    background: linear-gradient(135deg, var(--primary) 0%, rgba(255,255,255,0.1) 100%);
    border-radius: 16px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: black;
    font-weight: 800;
    font-size: 22px;
}

.profile-meta {
    display: flex;
    flex-direction: column;
}

.welcome {
    color: var(--text-muted);
    font-size: 14px;
    text-transform: uppercase;
    letter-spacing: 1px;
    font-weight: 700;
}

h1 {
    margin: 4px 0 0 0;
    font-size: 36px;
    font-weight: 800;
    letter-spacing: -0.5px;
    background: linear-gradient(135deg, #ffffff 0%, #b3b3b3 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 20px;
    margin-bottom: 50px;
}

.card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 18px;
    padding: 24px;
    position: relative;
    overflow: hidden;
    transition: border-color 0.2s, transform 0.2s;
}

.card:hover {
    transform: translateY(-2px);
    border-color: rgba(255, 255, 255, 0.1);
}

.card h2 {
    color: var(--primary);
    font-size: 38px;
    font-weight: 800;
    margin: 0 0 6px 0;
    letter-spacing: -1px;
}

.card p {
    color: var(--text-muted);
    margin: 0;
    font-size: 14px;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.section-title {
    font-size: 22px;
    font-weight: 700;
    letter-spacing: -0.3px;
    margin: 0 0 24px 0;
    display: flex;
    align-items: center;
    gap: 10px;
}

.section-title::after {
    content: '';
    flex: 1;
    height: 1px;
    background: var(--border);
}

.order-list-container {
    display: flex;
    flex-direction: column;
    gap: 16px;
}

.order-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 24px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    transition: background-color 0.2s, border-color 0.2s;
}

.order-card:hover {
    background: var(--card-light);
    border-color: rgba(255,255,255,0.08);
}

.order-main-details {
    display: flex;
    flex-direction: column;
}

.order-card h3 {
    margin: 0 0 14px 0;
    font-size: 18px;
    font-weight: 700;
    color: white;
}

.order-info-grid {
    display: flex;
    flex-wrap: wrap;
    gap: 24px;
}

.info-item {
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.info-label {
    font-size: 11px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    color: var(--text-muted);
    font-weight: 700;
}

.info-value {
    font-size: 14px;
    font-weight: 600;
}

.info-value.amount {
    color: var(--primary);
    font-weight: 700;
}

.status-pill {
    background: rgba(255, 255, 255, 0.05);
    border: 1px solid var(--border);
    padding: 2px 10px;
    border-radius: 30px;
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
}

.btn {
    padding: 12px 20px;
    background: var(--primary);
    color: black;
    text-decoration: none;
    border-radius: 12px;
    font-weight: 700;
    font-size: 14px;
    transition: all 0.2s ease;
    display: inline-flex;
    align-items: center;
    gap: 8px;
    white-space: nowrap;
}

.btn:hover {
    opacity: 0.9;
    transform: translateX(2px);
}

.empty-state-card {
    background: var(--card);
    border: 1px dashed var(--border);
    border-radius: 16px;
    padding: 40px;
    text-align: center;
    max-width: 500px;
    margin: 20px auto;
}

.empty-icon-box {
    width: 60px;
    height: 60px;
    background: rgba(255,255,255,0.02);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 16px;
    color: var(--text-muted);
}

.empty-state-card h3 {
    margin: 0 0 8px 0;
    font-size: 18px;
    font-weight: 700;
}

.empty-state-card p {
    color: var(--text-muted);
    margin: 0;
    font-size: 14px;
    line-height: 1.5;
}

@media(max-width: 768px) {
    body {
        padding-top: 70px;
    }
    .container {
        padding: 24px 0;
    }
    .order-card {
        flex-direction: column;
        align-items: stretch;
        gap: 20px;
    }
    .order-info-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 16px;
    }
    .btn {
        justify-content: center;
        width: 100%;
        box-sizing: border-box;
    }
}
</style>
</head>

<body>

<jsp:include page="delivery-header.jsp"/>

<div class="container">

    <header class="profile-greeting-wrapper">
        <div class="profile-avatar-badge">
            <%= agent.getUserName().substring(0, 1).toUpperCase() %>
        </div>
        <div class="profile-meta">
            <span class="welcome">Welcome Back</span>
            <h1><%= agent.getUserName() %></h1>
        </div>
    </header>

    <section class="cards">
        <div class="card">
            <h2>8</h2>
            <p>Assigned Orders</p>
        </div>
        <div class="card">
            <h2>3</h2>
            <p>Pending Pickup</p>
        </div>
        <div class="card">
            <h2>12</h2>
            <p>Delivered Today</p>
        </div>
        <div class="card">
            <h2>₹1250</h2>
            <p>Today's Earnings</p>
        </div>
    </section>

    <h2 class="section-title">Assigned Deliveries</h2>

    <div class="order-list-container">
    <%
    if(orders != null && !orders.isEmpty()){
        for(Order order : orders){
    %>
        <article class="order-card">
            <div class="order-main-details">
                <h3>Order #<%=order.getOrderId()%></h3>
                
                <div class="order-info-grid">
                    <div class="info-item">
                        <span class="info-label">Customer ID</span>
                        <span class="info-value">#<%=order.getUserId()%></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Restaurant ID</span>
                        <span class="info-value">#<%=order.getRestaurantId()%></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Amount</span>
                        <span class="info-value amount">₹<%=order.getTotalAmount()%></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Status</span>
                        <span class="info-value">
                            <span class="status-pill"><%=order.getStatus()%></span>
                        </span>
                    </div>
                </div>
            </div>

            <a href="<%=request.getContextPath()%>/delivery/order-details?orderId=<%=order.getOrderId()%>" class="btn">
                <span>View Details</span>
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7"></path>
                </svg>
            </a>
        </article>
    <%
        }
    } else {
    %>
        <div class="empty-state-card">
            <div class="empty-icon-box">
                <svg width="28" height="28" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
            </div>
            <h3>No Assigned Orders</h3>
            <p>You're all caught up! New delivery routes assigned by dispatchers will reveal inside this terminal dashboard interface.</p>
        </div>
    <%
    }
    %>
    </div>

</div>

</body>
</html>