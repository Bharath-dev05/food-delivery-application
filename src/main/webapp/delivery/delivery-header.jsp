<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User"%>

<%
User agent = (User) session.getAttribute("deliveryAgent");

if(agent == null){
    response.sendRedirect(request.getContextPath()+"/delivery/delivery-login.jsp");
    return;
}
%>

<style>
/* Header Context Container Styles */
.header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    height: 72px;
    background: linear-gradient(to bottom, rgba(15, 15, 20, 0.9) 0%, rgba(15, 15, 20, 0.8) 100%);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
    border-bottom: 1px solid var(--border);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 5%;
    z-index: 1000;
    box-sizing: border-box;
    font-family: system-ui, -apple-system, sans-serif;
}

/* Brand Identity Typography Typography */
.header .logo {
    font-weight: 800;
    font-size: 19px;
    letter-spacing: -0.5px;
    color: white;
    display: flex;
    align-items: center;
    gap: 8px;
}

/* Middle Navigation List Links */
.header nav {
    display: flex;
    align-items: center;
    gap: 28px;
}

.header nav a {
    color: var(--text-muted);
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
    transition: color 0.2s ease;
}

.header nav a:hover {
    color: white;
}

/* User Context Actions Widget */
.header .user {
    display: flex;
    align-items: center;
    gap: 12px;
}

.header .user-info-block {
    display: flex;
    align-items: center;
    gap: 10px;
    padding-right: 14px;
    border-right: 1px solid var(--border);
}

.header .avatar {
    width: 32px;
    height: 32px;
    background: var(--primary);
    color: black;
    border-radius: 8px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 700;
    font-size: 14px;
}

.header .username {
    font-size: 14px;
    font-weight: 600;
    color: white;
}

.header .logout-btn {
    color: #ff5252;
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
    padding: 6px 12px;
    border-radius: 8px;
    background: rgba(255, 82, 82, 0.05);
    border: 1px solid rgba(255, 82, 82, 0.1);
    transition: all 0.2s ease;
}

.header .logout-btn:hover {
    background: rgba(255, 82, 82, 0.15);
    border-color: rgba(255, 82, 82, 0.25);
}

/* Header Adaptability Mobile Collapse overrides */
@media (max-width: 768px) {
    .header {
        height: 64px;
        padding: 0 4%;
    }
    .header nav {
        display: none; /* Keeps layout completely clean on mobile delivery devices */
    }
    .header .username {
        display: none;
    }
    .header .user-info-block {
        border: none;
        padding-right: 0;
    }
}
</style>

<header class="header">

    <div class="logo">
        <span>🚴</span> FreshFare Delivery
    </div>

    <nav>
        <a href="${pageContext.request.contextPath}/delivery/dashboard">Dashboard</a>
        <a href="#">Assigned Orders</a>
        <a href="#">Delivery History</a>
    </nav>

    <div class="user">
        <div class="user-info-block">
            <span class="avatar">
                <%= agent.getUserName().substring(0,1).toUpperCase() %>
            </span>
            <span class="username">
                <%= agent.getUserName() %>
            </span>
        </div>

        <a href="${pageContext.request.contextPath}/DeliveryLogoutServlet" class="logout-btn">
            Logout
        </a>
    </div>

</header>