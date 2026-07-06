<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
Integer orderId = (Integer) session.getAttribute("orderId");

String paymentMethod =
(String) session.getAttribute("successPaymentMethod");

String paymentStatus =
(String) session.getAttribute("successPaymentStatus");

Double amount =
(Double) session.getAttribute("successOrderAmount");

if(orderId == null){
    response.sendRedirect(request.getContextPath()+"/views/home.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Successful</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
:root {
    --glow-opacity: 0.12;
    --success-green: #10b981;
    --success-green-bg: rgba(16, 185, 129, 0.1);
}

body {
    background: var(--bg);
    margin: 0;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    color: white;
    padding: 20px;
    box-sizing: border-box;
}

.success-card {
    width: 100%;
    max-width: 650px;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    padding: 40px;
    text-align: center;
    box-shadow: 0 20px 40px rgba(0,0,0,0.4), 0 0 50px rgba(0, 0, 0, 0.2);
    animation: fadeIn 0.6s cubic-bezier(0.16, 1, 0.3, 1);
}

/* Animations */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

@keyframes pulseGlow {
    0% { transform: scale(0.95); opacity: 0.4; }
    50% { transform: scale(1.1); opacity: 0.7; }
    100% { transform: scale(0.95); opacity: 0.4; }
}

@keyframes drive {
    0% { stroke-dashoffset: 240; }
    100% { stroke-dashoffset: 0; }
}

.icon-wrapper {
    position: relative;
    width: 90px;
    height: 90px;
    margin: 0 auto 24px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.icon-bg {
    position: absolute;
    width: 100%;
    height: 100%;
    background: var(--primary);
    border-radius: 50%;
    opacity: var(--glow-opacity);
    animation: pulseGlow 2.5s infinite ease-in-out;
}

.icon-svg {
    width: 48px;
    height: 48px;
    color: var(--primary);
    z-index: 2;
}

h1 {
    margin: 0 0 10px 0;
    font-size: 32px;
    font-weight: 800;
    letter-spacing: -0.5px;
    background: linear-gradient(135deg, #ffffff 0%, #b3b3b3 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.subtitle {
    color: var(--text-muted);
    margin: 0 0 32px 0;
    font-size: 16px;
    line-height: 1.5;
}

/* Live Map Animation Section */
.map-container {
    background: var(--card-light);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 24px;
    margin-bottom: 32px;
    position: relative;
    overflow: hidden;
}

.map-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 16px;
}

.live-indicator {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 12px;
    text-transform: uppercase;
    letter-spacing: 1px;
    font-weight: 700;
    color: var(--primary);
}

.pulse-dot {
    width: 8px;
    height: 8px;
    background: var(--primary);
    border-radius: 50%;
    box-shadow: 0 0 0 0 rgba(255,255,255,0.7);
    animation: pulseGlow 1.5s infinite;
}

.eta-text {
    font-size: 14px;
    color: var(--text-muted);
}

.eta-text b {
    color: white;
}

/* SVG Routing Animation */
.map-graphic {
    width: 100%;
    height: 100px;
}

.route-bg {
    stroke: var(--border);
    stroke-width: 6;
    stroke-linecap: round;
}

.route-live {
    stroke: var(--primary);
    stroke-width: 6;
    stroke-linecap: round;
    stroke-dasharray: 12, 6;
    animation: drive 15s linear infinite;
}

/* Details Grid Layout */
.details {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 16px;
    margin-bottom: 32px;
}

.box {
    background: var(--card-light);
    border: 1px solid var(--border);
    padding: 16px 20px;
    border-radius: 14px;
    text-align: left;
    transition: transform 0.2s, border-color 0.2s;
}

.box:hover {
    border-color: rgba(255,255,255,0.1);
    transform: translateY(-2px);
}

.box h3 {
    margin: 0 0 6px 0;
    font-size: 13px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    color: var(--text-muted);
}

.box p {
    margin: 0;
    font-size: 18px;
    font-weight: 600;
}

.box.amount p {
    color: var(--primary);
}

.status-badge {
    display: inline-block;
    padding: 2px 10px;
    border-radius: 99px;
    font-size: 13px;
    font-weight: 600;
    background: var(--success-green-bg);
    color: var(--success-green);
}

.actions {
    display: flex;
    gap: 16px;
}

.btn {
    flex: 1;
    padding: 16px 24px;
    border-radius: 14px;
    text-decoration: none;
    font-weight: 600;
    font-size: 15px;
    transition: all 0.2s ease;
    box-sizing: border-box;
    display: inline-flex;
    align-items: center;
    justify-content: center;
}

.btn.primary {
    background: var(--primary);
    color: black;
    box-shadow: 0 4px 14px rgba(0, 0, 0, 0.2);
}

.btn.primary:hover {
    opacity: 0.9;
    transform: translateY(-2px);
}

.btn.secondary {
    background: transparent;
    border: 1px solid var(--border);
    color: white;
}

.btn.secondary:hover {
    background: rgba(255, 255, 255, 0.05);
    border-color: var(--text-muted);
    transform: translateY(-2px);
}

@media(max-width: 550px) {
    .success-card {
        padding: 24px;
    }
    .details {
        grid-template-columns: 1fr;
    }
    .actions {
        flex-direction: column;
    }
    .btn {
        width: 100%;
    }
}
</style>
</head>

<body>

<div class="success-card">

    <!-- Success Visual Check Icon -->
    <div class="icon-wrapper">
        <div class="icon-bg"></div>
        <svg class="icon-svg" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
            <path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
        </svg>
    </div>

    <h1>Order Confirmed</h1>
    <p class="subtitle">
        Thank you for ordering with Fresh Fare.<br>
        Your delicious meal is now being prepared.
    </p>

    <!-- Animated Live Tracking Micro Map with Vector Icons -->
    <div class="map-container">
        <div class="map-header">
            <div class="live-indicator">
                <div class="pulse-dot"></div>
                Live Tracking
            </div>
            <div class="eta-text">Estimated delivery: <b>30-40 min</b></div>
        </div>
        
        <svg class="map-graphic" viewBox="0 0 500 100" fill="none" xmlns="http://www.w3.org/2000/svg">
            <!-- Background Static Route -->
            <path class="route-bg" d="M35 50 C 110 20, 160 80, 250 50 C 340 20, 390 70, 465 50" stroke="#2a2a2a"/>
            <!-- Active Moving Route Pulse Line -->
            <path class="route-live" d="M35 50 C 110 20, 160 80, 250 50 C 340 20, 390 70, 465 50" />
            
            <!-- Restaurant Kitchen Icon Marker -->
            <g transform="translate(15, 32)">
                <rect width="36" height="36" rx="18" fill="#222" stroke="#444" stroke-width="1.5"/>
                <path d="M11 15h14M11 19h14M13 23h10" stroke="white" stroke-width="2" stroke-linecap="round"/>
            </g>
            
            <!-- Destination Home Icon Marker -->
            <g transform="translate(450, 32)">
                <rect width="36" height="36" rx="18" fill="var(--primary)"/>
                <path d="M11 25V17L18 11L25 17V25H11Z" fill="black" stroke="black" stroke-width="1.5" stroke-linejoin="round"/>
            </g>
        </svg>
    </div>

    <div class="details">
        <div class="box">
            <h3>Order ID</h3>
            <p>#<%=orderId%></p>
        </div>

        <div class="box amount">
            <h3>Amount</h3>
            <p>₹<%= amount != null ? String.format("%.2f", amount) : "0.00" %></p>
        </div>

        <div class="box">
            <h3>Payment</h3>
            <p><%= paymentMethod != null ? paymentMethod.toUpperCase() : "N/A" %></p>
        </div>

        <div class="box">
            <h3>Payment Status</h3>
            <p>
                <span class="status-badge">
                    <%= paymentStatus != null
                    ? paymentStatus.substring(0,1).toUpperCase()+paymentStatus.substring(1)
                    : "N/A" %>
                </span>
            </p>
        </div>
    </div>

    <div class="actions">
        <a class="btn primary" href="<%=request.getContextPath()%>/ViewOrderServlet">
            Track Order
        </a>
        <a class="btn secondary" href="<%=request.getContextPath()%>/views/home.jsp">
            Continue Shopping
        </a>
    </div>

</div>

</body>

<%
session.removeAttribute("orderId");
session.removeAttribute("successPaymentMethod");
session.removeAttribute("successPaymentStatus");
session.removeAttribute("successOrderAmount");
%>
</html>