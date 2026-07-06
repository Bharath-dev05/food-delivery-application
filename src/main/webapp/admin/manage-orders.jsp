<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Order" %>
<%@ page import="com.tap.model.User" %>

<%
List<Order> orders = (List<Order>)request.getAttribute("orders");
List<User> deliveryAgents = (List<User>)request.getAttribute("deliveryAgents");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders | Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manage-orders.css">
    
    <style type="text/css">
    body {
        background: var(--bg);
        color: white;
        padding: 120px 40px 40px;
        font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
        margin: 0;
    }

    .container {
        max-width: 1280px;
        margin: 0 auto;
    }

    /* Page Header styling */
    .page-header {
        margin-bottom: 40px;
        animation: fadeIn 0.4s ease-out;
    }

    .page-title {
        font-size: 36px;
        font-weight: 800;
        letter-spacing: -0.5px;
        margin: 0;
        background: linear-gradient(135deg, #ffffff 0%, #b3b3b3 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .page-subtitle {
        color: var(--text-muted);
        font-size: 15px;
        margin: 8px 0 0 0;
    }

    /* Orders Grid Layout card lists */
    .orders-grid {
        display: flex;
        flex-direction: column;
        gap: 24px;
    }

    .order-card {
        background: var(--card);
        border: 1px solid var(--border);
        border-radius: 20px;
        padding: 28px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        transition: transform 0.2s cubic-bezier(0.16, 1, 0.3, 1), border-color 0.2s, background-color 0.2s;
        animation: fadeIn 0.5s ease-out both;
    }

    .order-card:hover {
        transform: translateY(-2px);
        background: var(--card-light);
        border-color: rgba(255, 255, 255, 0.1);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to { opacity: 1; transform: translateY(0); }
    }

    /* Order Header structure */
    .order-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding-bottom: 20px;
        border-bottom: 1px solid var(--border);
        margin-bottom: 24px;
    }

    .order-meta-left {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .id-icon {
        width: 22px;
        height: 22px;
        color: var(--text-muted);
    }

    .order-id {
        font-size: 20px;
        font-weight: 700;
        letter-spacing: -0.2px;
    }

    /* Status Pill Custom Badges */
    .status-badge {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 6px 14px;
        border-radius: 99px;
        font-size: 13px;
        font-weight: 700;
        text-transform: capitalize;
    }

    .status-dot {
        width: 6px;
        height: 6px;
        border-radius: 50%;
        background: currentColor;
    }

    .status-badge.pending, 
    .status-badge.placed {
        background: rgba(245, 158, 11, 0.1);
        color: #f59e0b;
    }

    .status-badge.preparing, 
    .status-badge.processing {
        background: rgba(59, 130, 246, 0.1);
        color: #3b82f6;
    }

    .status-badge.delivered, 
    .status-badge.completed {
        background: rgba(16, 185, 129, 0.1);
        color: #10b981;
    }

    .status-badge.cancelled, 
    .status-badge.failed {
        background: rgba(239, 68, 68, 0.1);
        color: #ef4444;
    }

    /* Core details grid metrics template matrix */
    .order-details {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 20px;
        margin-bottom: 28px;
    }

    .detail-box {
        background: rgba(255, 255, 255, 0.02);
        border: 1px solid rgba(255, 255, 255, 0.03);
        padding: 14px 18px;
        border-radius: 12px;
        display: flex;
        flex-direction: column;
        gap: 6px;
    }

    .detail-label {
        font-size: 11px;
        font-weight: 700;
        color: var(--text-muted);
        text-transform: uppercase;
        letter-spacing: 0.75px;
    }

    .detail-value {
        font-size: 15px;
        font-weight: 600;
    }

    .highlight-text {
        text-transform: uppercase;
        color: white;
        font-weight: 700;
    }

    /* Pricing & Action Blocks footer */
    .order-footer {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 24px;
        flex-wrap: wrap;
        padding-top: 16px;
        border-top: 1px dashed var(--border);
    }

    .total-block {
        display: flex;
        flex-direction: column;
    }

    .total-label {
        font-size: 12px;
        color: var(--text-muted);
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .total-price {
        font-size: 28px;
        font-weight: 800;
        color: var(--primary);
    }

    /* Actions Hub configuration elements */
    .actions-group {
        display: flex;
        align-items: center;
        gap: 12px;
        flex-wrap: wrap;
    }

    .inline-form {
        display: inline-flex;
    }

    .action-btn {
        border: none;
        padding: 12px 20px;
        border-radius: 12px;
        cursor: pointer;
        color: white;
        font-weight: 700;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 8px;
        transition: all 0.2s ease;
    }

    .action-btn:hover {
        transform: translateY(-2px);
        filter: brightness(1.15);
    }

    .action-btn:active {
        transform: translateY(0);
    }

    .preparing-btn { background: #2563eb; color: white; }
    .delivered-btn { background: #10b981; color: black; }
    .cancel-btn { background: #dc2626; color: white; }

    /* Clean Assignment Submodules Design styling */
    .assign-form {
        display: flex;
        align-items: center;
        gap: 10px;
        flex-wrap: wrap;
        background: rgba(255, 255, 255, 0.03);
        border: 1px solid var(--border);
        padding: 6px 6px 6px 14px;
        border-radius: 14px;
    }

    .assign-form select {
        padding: 8px 12px;
        border-radius: 10px;
        border: 1px solid var(--border);
        background: var(--bg);
        color: white;
        font-weight: 600;
        outline: none;
        cursor: pointer;
        min-width: 150px;
    }

    .assign-btn {
        background: #8b5cf6;
        color: white;
        border: none;
        padding: 10px 18px;
        border-radius: 10px;
        cursor: pointer;
        font-weight: 700;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 6px;
        transition: all 0.2s ease;
    }

    .assign-btn:hover {
        transform: translateY(-1px);
        filter: brightness(1.1);
    }

    .assigned-status {
        display: flex;
        align-items: center;
        gap: 8px;
        color: #10b981;
        font-weight: 700;
        font-size: 14px;
        padding: 10px 16px;
        background: rgba(16, 185, 129, 0.08);
        border-radius: 12px;
        border: 1px solid rgba(16, 185, 129, 0.15);
    }

    /* Core Icons template handles style overrides */
    .icon {
        width: 16px;
        height: 16px;
        stroke-width: 2.5;
    }

    /* Empty states dashboard setups handles */
    .empty-dashboard-state {
        background: var(--card);
        border: 1px solid var(--border);
        padding: 80px 40px;
        border-radius: 24px;
        text-align: center;
        max-width: 480px;
        margin: 80px auto 0;
        box-shadow: 0 20px 40px rgba(0,0,0,0.3);
    }

    .empty-svg-wrapper {
        width: 80px;
        height: 80px;
        background: rgba(255, 255, 255, 0.03);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 24px;
        color: var(--text-muted);
    }

    .empty-dashboard-state h2 {
        font-size: 24px;
        font-weight: 800;
        margin: 0 0 10px 0;
        color: white;
    }

    .empty-dashboard-state p {
        color: var(--text-muted);
        font-size: 15px;
        line-height: 1.6;
        margin: 0;
    }

    /* Responsive scaling view bounds queries */
    @media(max-width: 992px) {
        .order-footer {
            flex-direction: column;
            align-items: stretch;
            gap: 24px;
        }
        .actions-group {
            justify-content: flex-start;
        }
    }

    @media(max-width: 768px){
        body {
            padding: 100px 20px 20px;
        }

        .order-header {
            flex-direction: column;
            align-items: flex-start;
            gap: 14px;
        }

        .actions-group {
            flex-direction: column;
            align-items: stretch;
            width: 100%;
        }

        .inline-form, .action-btn, .assign-form {
            width: 100%;
        }

        .assign-form {
            box-sizing: border-box;
            padding: 12px;
            gap: 12px;
        }

        .assign-form select {
            width: 100%;
        }

        .assign-btn {
            width: 100%;
            justify-content: center;
        }

        .action-btn {
            justify-content: center;
            padding: 14px;
        }
    }
    </style>
</head>
<body>

<jsp:include page="admin-header.jsp"/>

<main class="container">
    <header class="page-header">
        <h1 class="page-title">Manage Orders</h1>
        <p class="page-subtitle">Incoming store traffic dashboard. Approve, fulfill, or manage cancellations.</p>
    </header>

    <% if(orders != null && !orders.isEmpty()){ %>
        
        <div class="orders-grid">
        <% 
            java.util.List<Order> reversedOrders = new java.util.ArrayList<>(orders);
            java.util.Collections.reverse(reversedOrders);

            for(Order order : reversedOrders){ 
                String statusClass = order.getStatus() != null ? order.getStatus().name().toLowerCase() : "pending";
        %>
            <article class="order-card">
                
                <div class="order-header">
                    <div class="order-meta-left">
                        <svg class="id-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>
                        <span class="order-id">Order #<%= order.getOrderId() %></span>
                    </div>

                    <span class="status-badge <%= statusClass %>">
                        <span class="status-dot"></span>
                        <%= order.getStatus() %>
                    </span>
                </div>

                <div class="order-details">
                    <div class="detail-box">
                        <span class="detail-label">User ID</span>
                        <span class="detail-value">#<%= order.getUserId() %></span>
                    </div>

                    <div class="detail-box">
                        <span class="detail-label">Restaurant ID</span>
                        <span class="detail-value">#<%= order.getRestaurantId() %></span>
                    </div>

                    <div class="detail-box">
                        <span class="detail-label">Payment Mode</span>
                        <span class="detail-value highlight-text"><%= order.getPaymentMethod() %></span>
                    </div>

                    <div class="detail-box">
                        <span class="detail-label">Timestamp</span>
                        <time class="detail-value"><%= order.getOrderDate() %></time>
                    </div>
                </div>

                <div class="order-footer">
                    <div class="total-block">
                        <span class="total-label">Invoice Value</span>
                        <div class="total-price">₹<%= String.format("%.2f", order.getTotalAmount()) %></div>
                    </div>

                    <div class="actions-group">
                        <form action="${pageContext.request.contextPath}/admin/update-order" method="post" class="inline-form">
                            <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                            <input type="hidden" name="status" value="preparing">
                            <button class="action-btn preparing-btn" type="submit">
                                <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                                <span>Preparing</span>
                            </button>
                        </form>

                        <form action="${pageContext.request.contextPath}/admin/update-order" method="post" class="inline-form">
                            <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                            <input type="hidden" name="status" value="delivered">
                            <button class="action-btn delivered-btn" type="submit">
                                <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
                                <span>Delivered</span>
                            </button>
                        </form>

                        <form action="${pageContext.request.contextPath}/admin/update-order" method="post" class="inline-form">
                            <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                            <input type="hidden" name="status" value="cancelled">
                            <button class="action-btn cancel-btn" type="submit">
                                <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="15" y1="9" x2="9" y2="15"></line><line x1="9" y1="9" x2="15" y2="15"></line></svg>
                                <span>Cancel</span>
                            </button>
                        </form>
                        
                        <% if( !order.getStatus().name().equalsIgnoreCase("delivered")) { %>
                            <form action="${pageContext.request.contextPath}/AssignDeliveryServlet" method="post" class="assign-form">
                                <input type="hidden" name="orderId" value="<%=order.getOrderId()%>">
                                <select name="deliveryAgentId">
                                    <% for(User agent : deliveryAgents){ %>
                                        <option value="<%=agent.getUserId()%>"><%=agent.getUserName()%></option>
                                    <% } %>
                                </select>
                                <button class="assign-btn">
                                    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                        <path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                                    </svg>
                                    <span>Assign</span>
                                </button>
                            </form>
                        <% } else { %>
                            <div class="assigned-status">
                                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                </svg>
                                <span>Delivery Agent Assigned</span>
                            </div>
                        <% } %>
                    </div>
                </div>

            </article>
        <% } %>
        </div>

    <% } else { %>

        <div class="empty-dashboard-state">
            <div class="empty-svg-wrapper">
                <svg width="40" height="40" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0a2 2 0 01-2 2H6a2 2 0 01-2-2m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"></path>
                </svg>
            </div>
            <h2>No Active Orders</h2>
            <p>Live customer traffic and pending orders will display within this operational hub panel.</p>
        </div>

    <% } %>
</main>

<jsp:include page="/views/footer.jsp"/>

</body>
</html>