<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Restaurant"%>

<%
List<Restaurant> restaurants = (List<Restaurant>)request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurant Control Center</title>
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">

    <style>
        /* --- 1. FIXED CORE DESIGN VARIABLES (YOUR COLORS) --- */
        :root {
            --bg: #0f1115;
            --card: #1a1d24;
            --card-light: #222733;
            --primary: #ff6b35;
            --primary-hover: #ff814f;
            --text: #ffffff;
            --text-muted: #a0a7b5;
            --border: #2f3542;
            
            /* Status Accents */
            --clr-open: #22c55e;
            --clr-delete: #ef4444;
        }

        body {
            background-color: var(--bg);
            color: var(--text);
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            padding-top: 120px;
            margin: 0;
        }

        .container {
            max-width: 1350px;
            margin: 0 auto;
            padding: 0 30px 60px;
        }

        /* --- 2. HEADER & TOP ACTION ROW --- */
        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 40px;
            border-bottom: 1px solid var(--border);
            padding-bottom: 24px;
        }

        .page-title h1 {
            font-size: 36px;
            font-weight: 800;
            margin: 0;
            letter-spacing: -0.5px;
        }

        .add-restaurant-link {
            background: var(--primary);
            color: white;
            padding: 12px 24px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 700;
            font-size: 15px;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s ease;
        }

        .add-restaurant-link:hover {
            background: var(--primary-hover);
            transform: translateY(-1px);
        }

        /* --- 3. PREMIUM MINIMALIST GRID --- */
        .restaurant-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
            gap: 30px;
        }

        .res-card {
            background: var(--card);
            border-radius: 24px;
            padding: 28px;
            position: relative;
            display: flex;
            flex-direction: column;
            border: 1px solid var(--border);
            transition: transform 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94), background-color 0.3s ease;
        }

        /* Interactive Left Border Accent Dynamic Engine */
        .res-card::after {
            content: "";
            position: absolute;
            left: 0;
            top: 35px;
            bottom: 35px;
            width: 4px;
            border-radius: 0 4px 4px 0;
            background: var(--text-muted);
        }

        .res-card.is-active::after { background: var(--clr-open); }
        .res-card.is-closed::after { background: var(--clr-delete); }

        .res-card:hover {
            transform: translateY(-4px);
            background: var(--card-light);
        }

        /* --- 4. PROFILE LAYOUT INTERNALS --- */
        .card-header {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 24px;
        }

        .thumb-wrapper {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            padding: 3px;
            background: linear-gradient(135deg, var(--border), transparent);
            flex-shrink: 0;
        }

        .thumb-wrapper img {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            object-fit: cover;
        }

        .res-id-badge {
            font-size: 11px;
            font-weight: 700;
            color: var(--text-muted);
            letter-spacing: 0.5px;
        }

        .res-name {
            font-size: 22px;
            font-weight: 700;
            margin: 2px 0 4px;
            color: var(--text);
        }

        .res-cuisine {
            color: var(--primary);
            font-weight: 600;
            font-size: 14px;
        }

        /* Grid Metrics Cluster */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid var(--border);
            padding: 12px;
            border-radius: 16px;
            margin-bottom: 24px;
            text-align: center;
        }

        .stat-item {
            display: flex;
            flex-direction: column;
            gap: 2px;
        }

        .stat-item:not(:last-child) {
            border-right: 1px solid var(--border);
        }

        .stat-label {
            font-size: 10px;
            font-weight: 700;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .stat-value {
            font-size: 13.5px;
            font-weight: 600;
            color: var(--text);
        }

        /* --- 5. COMPACT MANAGEMENT BUTTON MATRIX --- */
        .action-matrix {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-top: auto;
        }

        .action-btn {
            padding: 11px;
            border-radius: 12px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            text-align: center;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid var(--border);
            color: var(--text);
            background: transparent;
        }

        /* High-contrast border definitions */
        .btn-menu { background: rgba(34, 197, 94, 0.05); border-color: rgba(34, 197, 94, 0.25); color: var(--clr-open); }
        .btn-edit { background: rgba(59, 130, 246, 0.05); border-color: rgba(59, 130, 246, 0.25); color: #3b82f6; }
        .btn-toggle { background: rgba(245, 158, 11, 0.05); border-color: rgba(245, 158, 11, 0.25); color: #f59e0b; }
        .btn-delete { background: rgba(239, 68, 68, 0.05); border-color: rgba(239, 68, 68, 0.25); color: var(--clr-delete); }

        .action-btn:hover {
            transform: translateY(-1.5px);
            filter: brightness(1.15);
        }

        /* Dynamic Absolute Status Labels */
        .status-float {
            position: absolute;
            top: 24px;
            right: 24px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        .text-open { color: var(--clr-open); }
        .text-closed { color: var(--clr-delete); }

        @media (max-width: 768px) {
            .top-bar { flex-direction: column; align-items: stretch; gap: 16px; }
            .restaurant-grid { grid-template-columns: 1fr; }
            .container { padding: 0 20px; }
        }
    </style>
</head>

<body>

<jsp:include page="admin-header.jsp"/>

<main class="container">

    <div class="top-bar">
        <div class="page-title">
            <h1>Manage Restaurants</h1>
            <p style="color: var(--text-muted); margin: 4px 0 0; font-size: 14px;">Monitor store states, branch records, and live assignments</p>
        </div>

        <a class="add-restaurant-link" href="${pageContext.request.contextPath}/admin/add-restaurant.jsp">
            <svg style="width:16px;height:16px;" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
            <span>Add Branch</span>
        </a>
    </div>

    <div class="restaurant-grid">
    <%
    if(restaurants != null){
        for(Restaurant r : restaurants){
    %>
        <div class="res-card <%= r.isActive() ? "is-active" : "is-closed" %>">
            
            <span class="status-float <%= r.isActive() ? "text-open" : "text-closed" %>">
                <%= r.isActive() ? "● Open" : "○ Closed" %>
            </span>

            <div class="card-header">
                <div class="thumb-wrapper">
                    <img src="<%=r.getRestaurantImageURL()%>" alt="Kitchen Brand Asset">
                </div>
                <div>
                    <span class="res-id-badge">ID: #<%= r.getRestaurantId() %></span>
                    <h2 class="res-name"><%=r.getName()%></h2>
                    <span class="res-cuisine"><%=r.getCuisineType()%></span>
                </div>
            </div>

            <div class="stats-row">
                <div class="stat-item">
                    <span class="stat-label">Rating</span>
                    <span class="stat-value">⭐ <%=r.getRating()%></span>
                </div>
                <div class="stat-item">
                    <span class="stat-label">Delivery</span>
                    <span class="stat-value">⏱ <%=r.getDeliveryTime()%>m</span>
                </div>
                <div class="stat-item">
                    <span class="stat-label">Location</span>
                    <span class="stat-value" style="text-overflow: ellipsis; white-space: nowrap; overflow: hidden; max-width: 80px;">
                        <%=r.getAddress()%>
                    </span>
                </div>
            </div>

            <div class="action-matrix">
                <a class="action-btn btn-menu" href="${pageContext.request.contextPath}/admin/menu?restaurantId=<%=r.getRestaurantId()%>">
                    Menu
                </a>

                <a class="action-btn btn-edit" href="${pageContext.request.contextPath}/EditRestaurantServlet?restaurantId=<%=r.getRestaurantId()%>">
                    Edit
                </a>

                <a class="action-btn btn-toggle" href="${pageContext.request.contextPath}/admin/toggle-restaurant?restaurantId=<%=r.getRestaurantId()%>">
                    <%= r.isActive() ? "Close" : "Reopen" %>
                </a>

                <a class="action-btn btn-delete" 
                   onclick="return confirm('Delete restaurant and all menus?')"
                   href="${pageContext.request.contextPath}/admin/delete-restaurant?restaurantId=<%=r.getRestaurantId()%>">
                    Delete
                </a>
            </div>
        </div>
    <%
        }
    }
    %>
    </div>

</main>



</body>
</html>