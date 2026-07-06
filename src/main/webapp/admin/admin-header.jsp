<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>


<%
User admin = (User)session.getAttribute("adminUser");

if(admin == null){
    response.sendRedirect(request.getContextPath() + "/admin/admin-login.jsp");
    return;
}
%>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
/* --- 1. CORE TOP BAR FRAMEWORK --- */
.admin-top-header {
    width: 100%;
    height: 80px;
    background: var(--card);
    border-bottom: 1px solid var(--border);
    position: fixed;
    top: 0;
    left: 0;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 40px;
    box-sizing: border-box;
    z-index: 1000;
}

/* Minimalist Logo Alignment */
.admin-brand {
    font-size: 22px;
    font-weight: 800;
    color: var(--text);
    letter-spacing: -0.5px;
    text-decoration: none;
}

.admin-brand span {
    color: var(--primary);
}

/* --- 2. HORIZONTAL NAV LINKS --- */
.admin-nav-links {
    display: flex;
    align-items: center;
    gap: 8px;
    height: 100%;
}

.admin-nav-links a {
    text-decoration: none;
    color: var(--text-muted);
    padding: 10px 16px;
    border-radius: 10px;
    font-size: 14px;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 8px;
    transition: all 0.2s ease;
}

.admin-nav-links a:hover {
    background: rgba(255, 255, 255, 0.03);
    color: var(--text);
}

/* Active State Styles matching system */
.admin-nav-links .active,
.admin-nav-links a:focus {
    background: rgba(255, 107, 53, 0.1);
    color: var(--primary);
}

/* --- 3. COMPACT RIGHT PROFILE REGION --- */
.admin-header-right {
    display: flex;
    align-items: center;
    gap: 20px;
}

.admin-mini-profile {
    display: flex;
    align-items: center;
    gap: 12px;
    padding-right: 16px;
    border-right: 1px solid var(--border);
}

.admin-mini-avatar {
    width: 38px;
    height: 38px;
    border-radius: 10px;
    background: rgba(255, 107, 53, 0.15);
    color: var(--primary);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 15px;
    font-weight: 700;
    border: 1px solid rgba(255, 107, 53, 0.25);
}

.mini-meta {
    display: flex;
    flex-direction: column;
}

.mini-name {
    font-size: 14px;
    font-weight: 700;
    color: var(--text);
    max-width: 120px;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
}

.mini-role {
    color: var(--text-muted);
    font-size: 11px;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

/* Logout Button Link Refactor */
.logout-header-btn {
    text-decoration: none;
    color: #ef4444;
    padding: 10px 14px;
    border-radius: 10px;
    font-size: 13px;
    font-weight: 700;
    display: flex;
    align-items: center;
    gap: 6px;
    background: rgba(239, 68, 68, 0.05);
    border: 1px solid rgba(239, 68, 68, 0.15);
    transition: all 0.2s ease;
}

.logout-header-btn:hover {
    background: rgba(239, 68, 68, 0.12);
    transform: translateY(-1px);
}

/* SVG Icon Controls */
.header-icon {
    width: 16px;
    height: 16px;
    color: inherit;
    flex-shrink: 0;
}

/* --- 4. NEW CONTENT AREA SPACING --- */
.page-content {
    margin-left: 0 !important; /* Overrides the old 280px sidebar push completely */
    padding: 120px 40px 40px !important; /* Top space accommodates the floating layout */
    box-sizing: border-box;
}

/* --- 5. RESPONSIVE COMPACT LAYOUT DRIVER --- */
@media(max-width: 992px){
    .admin-top-header {
        height: auto;
        flex-direction: column;
        padding: 20px;
        gap: 16px;
        position: relative;
    }
    
    .admin-nav-links {
        width: 100%;
        flex-wrap: wrap;
        justify-content: center;
        gap: 6px;
    }
    
    .admin-header-right {
        width: 100%;
        justify-content: space-between;
        border-top: 1px solid var(--border);
        padding-top: 14px;
    }

    .page-content {
        padding: 40px 20px 20px !important;
    }
}
</style>

<header class="admin-top-header">

    <a href="${pageContext.request.contextPath}/admin/dashboard.jsp" class="admin-brand">
        FreshFare<span>Admin</span>
    </a>

    <nav class="admin-nav-links" aria-label="Dashboard Admin Navigation">
        <a href="${pageContext.request.contextPath}/admin/dashboard">
            <svg class="header-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path><polyline points="9 22 9 12 15 12 15 22"></polyline></svg>
            <span>Dashboard</span>
        </a>

        <a href="${pageContext.request.contextPath}/admin/add-restaurant.jsp">
            <svg class="header-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 5v14M5 12h14"></path></svg>
            <span>Add Restaurant</span>
        </a>

        <a href="${pageContext.request.contextPath}/admin/restaurants">
            <svg class="header-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect><line x1="9" y1="3" x2="9" y2="21"></line></svg>
            <span>Restaurants</span>
        </a>

        <a href="${pageContext.request.contextPath}/admin/orders">
            <svg class="header-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 16 12 14 15 10 15 8 12 2 12"></polyline><path d="M5.45 5.11L2 12v6a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-6l-3.45-6.89A2 2 0 0 0 16.76 4H7.24a2 2 0 0 0-1.79 1.11z"></path></svg>
            <span>Orders</span>
        </a>

        <a href="${pageContext.request.contextPath}/admin/users">
            <svg class="header-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
            <span>Users</span>
        </a>
    </nav>

    <div class="admin-header-right">
        <div class="admin-mini-profile">
            <div class="admin-mini-avatar">
                <%= admin.getUserName().substring(0,1).toUpperCase() %>
            </div>
            <div class="mini-meta">
                <span class="mini-name"><%= admin.getUserName() %></span>
                <span class="mini-role"><%= admin.getRole() %></span>
            </div>
        </div>

        <a href="${pageContext.request.contextPath}/AdminLogoutServlet" class="logout-header-btn">
            <svg class="header-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path><polyline points="16 17 21 12 16 7"></polyline><line x1="21" y1="12" x2="9" y2="12"></line></svg>
            <span>Logout</span>
        </a>
    </div>

</header>