<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="com.tap.model.Order"%>

<%
List<Order> orders = (List<Order>) request.getAttribute("ordersByUserId");
Map<Integer, String> restaurantNames = (Map<Integer, String>) request.getAttribute("restaurantNames");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders | Fresh Fare</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
   
<style type="text/css">
/* Container framework contexts */
body {
    background: var(--bg);
    color: var(--text);
    padding: 120px 40px 40px;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
}

.container {
    max-width: 1280px;
    margin: 0 auto;
}

/* Page Header Structure */
.page-header {
    margin-bottom: 44px;
}

.page-title {
    font-size: 38px;
    font-weight: 800;
    letter-spacing: -0.5px;
}

.page-subtitle {
    color: var(--text-muted);
    margin-top: 8px;
    font-size: 15px;
}

/* Strict Responsive Grid Engine */
.orders-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(360px, 1fr));
    gap: 30px;
}

/* Premium Card Material Framework */
.order-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    padding: 24px;
    display: flex;
    flex-direction: column;
    gap: 20px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.order-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
}

/* Card Upper Status Line Block */
.order-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
}

.order-id-wrapper {
    display: flex;
    align-items: center;
    gap: 8px;
    color: var(--text-muted);
}

.id-icon {
    width: 16px;
    height: 16px;
}

.order-id {
    font-size: 14px;
    font-weight: 700;
    font-variant-numeric: tabular-nums;
}

/* State Engine Status Pills (Adapts directly to your lowercase mapping) */
.status-pill {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 14px;
    border-radius: 30px;
    font-size: 13px;
    font-weight: 700;
    text-transform: capitalize;
    background: rgba(156, 163, 175, 0.1);
    color: #9ca3af;
}

.status-pill.delivered, 
.status-pill.completed, 
.status-pill.success {
    background: rgba(34, 197, 94, 0.1);
    color: #22c55e;
}

.status-pill.pending, 
.status-pill.processing, 
.status-pill.placed {
    background: rgba(245, 158, 11, 0.1);
    color: #f59e0b;
}

.status-pill.cancelled, 
.status-pill.failed {
    background: rgba(239, 68, 68, 0.1);
    color: #ef4444;
}

/* Live indicators animation */
.pulse-dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: currentColor;
}

/* Content Matrix Field values */
.order-info {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
    background: var(--card-light, #f9fafb);
    padding: 16px;
    border-radius: 16px;
    border: 1px solid var(--border);
}

.info-box {
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.label {
    font-size: 12px;
    color: var(--text-muted);
    text-transform: uppercase;
    letter-spacing: 0.5px;
    font-weight: 600;
}

.value {
    font-size: 15px;
    font-weight: 700;
    color: var(--text);
}

.restaurant-name-value {
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
}

/* Footer Financial Settlements */
.total-section {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    margin-top: auto;
    padding-top: 4px;
}

.amount-block {
    display: flex;
    flex-direction: column;
}

.label-sub {
    font-size: 12px;
    color: var(--text-muted);
    margin-bottom: 2px;
}

.total-amount {
    font-size: 22px;
    font-weight: 800;
    color: var(--text);
}

/* Payment system badges styling handles */
.payment-method-badge {
    display: flex;
    align-items: center;
    gap: 6px;
    font-size: 13px;
    font-weight: 600;
    color: var(--text-muted);
    background: var(--border);
    padding: 6px 12px;
    border-radius: 10px;
    text-transform: uppercase;
}

.wallet-icon {
    width: 14px;
    height: 14px;
}

/* Empty State Canvas Block */
.empty-state {
    text-align: center;
    max-width: 420px;
    margin: 80px auto;
}

.empty-icon {
    font-size: 60px;
    margin-bottom: 20px;
}

.empty-state h2 {
    font-size: 24px;
    font-weight: 800;
    margin-bottom: 8px;
}

.empty-state p {
    color: var(--text-muted);
    margin-bottom: 28px;
    font-size: 15px;
}

.shop-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: var(--primary, #22c55e);
    color: white;
    text-decoration: none;
    padding: 14px 28px;
    border-radius: 14px;
    font-weight: 700;
    transition: all 0.2s ease;
}

.shop-btn:hover {
    filter: brightness(1.06);
    transform: translateY(-1px);
}

.shop-btn:hover .animate-arrow {
    transform: translateX(3px);
}

.animate-arrow {
    width: 16px;
    height: 16px;
    transition: transform 0.2s ease;
}

/* Responsive Grid Adaptation Breakpoints */
@media (max-width: 768px) {
    body {
        padding: 90px 16px 16px;
    }

    .page-title {
        font-size: 32px;
    }

    .orders-grid {
        grid-template-columns: 1fr;
        gap: 20px;
    }
}
</style>
</head>
<body>

<jsp:include page="header.jsp"/>

<main class="container">
    <header class="page-header">
        <h1 class="page-title">Order History</h1>
        <p class="page-subtitle">Track, manage, and review your past culinary journeys</p>
    </header>

    <% if(orders != null && !orders.isEmpty()){ %>

        <div class="orders-grid">
        <%
        
        java.util.List<Order> reversedOrders = new java.util.ArrayList<>(orders);
        java.util.Collections.reverse(reversedOrders);
        for(Order order : reversedOrders){
            String restaurantName = restaurantNames.get(order.getOrderId());
            String statusClass = order.getStatus() != null ? order.getStatus().name().toLowerCase() : "pending";
        %>
            <article class="order-card">
                
                <div class="order-header">
                    <div class="order-id-wrapper">
                        <svg class="icon id-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                        <span class="order-id">ID #<%= order.getOrderId() %></span>
                    </div>
                    <span class="status-pill <%= statusClass %>">
                        <span class="pulse-dot"></span>
                        <%= order.getStatus() %>
                    </span>
                </div>

                <div class="order-info">
                    <div class="info-box">
                        <span class="label">Restaurant</span>
                        <div class="value restaurant-name-value"><%= (restaurantName != null) ? restaurantName : "Partner Kitchen" %></div>
                    </div>

                    <div class="info-box">
                        <span class="label">Placed On</span>
                        <time class="value"><%= order.getOrderDate() %></time>
                    </div>
                </div>

                <div class="total-section">
                    <div class="amount-block">
                        <span class="label-sub">Paid Amount</span>
                        <div class="total-amount">₹<%= String.format("%.2f", order.getTotalAmount()) %></div>
                    </div>

                    <div class="payment-method-badge">
                        <svg class="icon wallet-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="5" width="20" height="14" rx="2" ry="2"></rect><line x1="2" y1="10" x2="22" y2="10"></line></svg>
                        <span><%= order.getPaymentMethod() %></span>
                    </div>
                </div>

            </article>
        <%
        }
        %>
        </div>

    <% } else { %>

        <div class="empty-state">
            <div class="empty-icon">📦</div>
            <h2>No Orders Found</h2>
            <p>Your order history is completely clear. Let's fix that!</p>
            <a href="<%=request.getContextPath()%>/restaurants" class="shop-btn">
                <span>Start Exploring Food</span>
                <svg class="icon animate-arrow" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
            </a>
        </div>

    <% } %>
</main>

<jsp:include page="footer.jsp"/>

</body>
</html>