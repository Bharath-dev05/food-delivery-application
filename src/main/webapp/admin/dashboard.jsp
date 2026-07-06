<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>
<%@ page import="com.tap.model.DashboardStats" %>

<%
DashboardStats stats =
(DashboardStats)request.getAttribute("stats");
%>

<%
User admin = (User)session.getAttribute("adminUser");

if(admin == null){
    response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
    return;
}
%>



<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | FreshFare Control Panel</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
/* --- 1. DASHBOARD FRAMEWORK SPACING --- */
body {
    background: var(--bg);
    color: var(--text, #ffffff);
    font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    padding: 0;
    margin: 0;
}

/* Aligns fluidly below the administrative floating top-header */
.content {
    max-width: 1280px;
    margin: 0 auto;
    padding: 120px 40px 60px;
    box-sizing: border-box;
    width: 100%;
}

/* --- 2. WELCOME HERO SECTION --- */
.welcome-hero {
    margin-bottom: 40px;
}

.welcome-label {
    color: var(--text-muted);
    font-size: 15px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 1px;
    display: flex;
    align-items: center;
    gap: 6px;
}

.welcome-hero h1 {
    margin: 6px 0 0 0;
    font-size: 42px;
    font-weight: 800;
    letter-spacing: -1px;
}

/* --- 3. ANALYTICAL COUNTER CARDS MATRIX --- */
.analytics-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap: 24px;
    margin-bottom: 50px;
}

.metric-card {
    background: var(--card);
    border: 1px solid var(--border);
    padding: 28px;
    border-radius: 24px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    position: relative;
    overflow: hidden;
    transition: transform 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94), background-color 0.2s;
}

.metric-card:hover {
    transform: translateY(-4px);
    background: var(--card-light);
}

/* Subtle accent block on metrics numbers */
.metric-card h2 {
    color: var(--text);
    font-size: 42px;
    font-weight: 800;
    margin: 0 0 6px 0;
    letter-spacing: -0.5px;
}

.metric-card.primary-metric h2 {
    color: var(--primary);
}

.metric-card p {
    color: var(--text-muted);
    margin: 0;
    font-size: 15px;
    font-weight: 600;
}

/* --- 4. QUICK OPERATIONS SYSTEM CONTROLS --- */
.section-headline {
    font-size: 22px;
    font-weight: 800;
    margin-bottom: 24px;
    letter-spacing: -0.3px;
}

.actions-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 24px;
}

.action-card {
    background: var(--card);
    border: 1px solid var(--border);
    padding: 28px;
    border-radius: 24px;
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    transition: all 0.2s ease;
}

.action-card:hover {
    border-color: rgba(255, 107, 53, 0.3);
}

.action-card h3 {
    margin: 0 0 8px 0;
    font-size: 19px;
    font-weight: 700;
}

.action-card p {
    color: var(--text-muted);
    margin: 0 0 24px 0;
    font-size: 14.5px;
    line-height: 1.5;
    flex-grow: 1;
}

/* Unified actionable structural button anchors */
.action-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 11px 22px;
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid var(--border);
    color: var(--text);
    text-decoration: none;
    border-radius: 14px;
    font-size: 14px;
    font-weight: 700;
    transition: all 0.2s ease;
}

.action-btn.btn-accent {
    background: var(--primary);
    border-color: var(--primary);
    color: #ffffff;
}

.action-btn:hover {
    transform: translateY(-1px);
}

.action-btn.btn-accent:hover {
    filter: brightness(1.1);
}

.action-btn:not(.btn-accent):hover {
    background: rgba(255, 255, 255, 0.08);
}

.btn-arrow-icon {
    width: 14px;
    height: 14px;
    color: inherit;
}

/* --- 5. RESPONSIVE BREAKPOINT MATRICES --- */
@media(max-width: 768px) {
    .content {
        padding: 100px 20px 40px;
    }
    .welcome-hero h1 {
        font-size: 32px;
    }
    .actions-grid {
        grid-template-columns: 1fr;
    }
}
</style>

</head>

<body>

<jsp:include page="admin-header.jsp"/>

<main class="content">

    <header class="welcome-hero">
        <div class="welcome-label">
            <span>System Console Overview</span>
        </div>
        <h1><%= admin.getUserName() %></h1>
    </header>

    <section class="analytics-grid" aria-label="System Metrics Counter Panels">
        
        <div class="metric-card">
            <h2><%= stats.getTotalRestaurants() %></h2>
            <p>Active Branches</p>
        </div>

        <div class="metric-card">
           <h2><%= stats.getTotalOrders() %></h2>
            <p>Incoming Orders</p>
        </div>

        <div class="metric-card">
           <h2><%= stats.getTotalUsers() %></h2>
            <p>Registered Accounts</p>
        </div>

        <div class="metric-card primary-metric">
            <h2>₹<%= stats.getTotalRevenue() %></h2>
            <p>Net Gross Earnings</p>
        </div>

    </section>

    <section class="quick-actions-panel">

        <h2 class="section-headline">Administrative Operations</h2>

        <div class="actions-grid">

            <article class="action-card">
                <h3>Add Restaurant</h3>
                <p>Register and establish a new merchant branch deployment network within the food ordering tracking matrix.</p>
                <a class="action-btn btn-accent" href="${pageContext.request.contextPath}/admin/add-restaurant.jsp">
                    <span>Add Branch</span>
                    <svg class="btn-arrow-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                </a>
            </article>

            <article class="action-card">
                <h3>Manage Branch Inventory</h3>
                <p>Modify existing restaurants structural metrics, alter cuisine assignments, and update underlying menu objects data.</p>
                <a class="action-btn" href="${pageContext.request.contextPath}/admin/restaurants">
                    <span>Manage Restaurants</span>
                    <svg class="btn-arrow-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                </a>
            </article>

            <article class="action-card">
                <h3>Order Pipeline</h3>
                <p>Track delivery routes, evaluate transaction checkouts, view active states status, or investigate past failures logs.</p>
                <a class="action-btn" href="${pageContext.request.contextPath}/admin/orders">
                    <span>View Orders</span>
                    <svg class="btn-arrow-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                </a>
            </article>

        </div>

    </section>

</main>

</body>
</html>