<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.tap.model.User" %>

<%
List<User> users = (List<User>)request.getAttribute("users");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Users | Admin Control Center</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
/* --- 1. CORE LAYOUT SPACING --- */
body {
    background: var(--bg);
    color: var(--text, #ffffff);
    font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    padding: 0;
    margin: 0;
}

/* Accommodates space for your modern top admin-header floating element */
.container {
    max-width: 1280px;
    margin: 0 auto;
    padding: 120px 40px 60px;
    box-sizing: border-box;
}

/* --- 2. HEADER TYPOGRAPHY --- */
.page-header {
    margin-bottom: 35px;
}

.page-title {
    font-size: 36px;
    font-weight: 800;
    letter-spacing: -0.5px;
    margin: 0;
}

.page-subtitle {
    color: var(--text-muted);
    font-size: 14px;
    margin-top: 6px;
    font-weight: 500;
}

/* --- 3. PREMIUM SURFACE CONTAINER --- */
.table-responsive-wrapper {
    width: 100%;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    overflow-x: auto; /* Ensures seamless swiping on mobile screens */
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
}

.user-dashboard-table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    text-align: left;
}

/* --- 4. HEADER ROW ELEMENTS --- */
.user-dashboard-table th {
    background: var(--card-light);
    color: var(--text-muted);
    font-size: 13px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    padding: 20px 24px;
    border-bottom: 1px solid var(--border);
}

/* --- 5. DATA ROWS & CELL DESIGN --- */
.user-dashboard-table td {
    padding: 18px 24px;
    border-bottom: 1px solid var(--border);
    font-size: 15px;
    color: var(--text);
    vertical-align: middle;
    white-space: nowrap;
}

.user-dashboard-table tr:last-child td {
    border-bottom: none;
}

.user-dashboard-table tr:hover td {
    background: rgba(255, 255, 255, 0.015);
}

/* Identity Column with Avatar Squircle */
.user-profile-identity {
    display: flex;
    align-items: center;
    gap: 14px;
}

.user-avatar-mini {
    width: 40px;
    height: 40px;
    border-radius: 12px;
    background: rgba(255, 107, 53, 0.1);
    color: var(--primary);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 15px;
    font-weight: 700;
    border: 1px solid rgba(255, 107, 53, 0.2);
    flex-shrink: 0;
}

.user-meta-name {
    font-weight: 700;
    color: var(--text);
}

.user-id-tag {
    font-size: 11px;
    color: var(--text-muted);
    font-family: monospace;
}

.email-txt {
    color: var(--text-muted);
    font-weight: 500;
}

.address-txt {
    max-width: 250px;
    overflow: hidden;
    text-overflow: ellipsis;
    color: var(--text-muted);
}

/* Dynamic State Badges for User Roles */
.role-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 14px;
    border-radius: 30px;
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.3px;
}

.role-badge::before {
    content: "";
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: currentColor;
}

/* Color schemes for varying roles */
.role-badge.admin {
    background: rgba(255, 107, 53, 0.12);
    color: var(--primary);
}

.role-badge.customer, .role-badge.user {
    background: rgba(59, 130, 246, 0.12);
    color: #3b82f6;
}

/* --- 6. ACTION LINK CONTROL BUTTONS --- */
.view-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 18px;
    border-radius: 12px;
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid var(--border);
    color: var(--text);
    text-decoration: none;
    font-size: 13.5px;
    font-weight: 600;
    transition: all 0.2s ease;
}

.view-btn:hover {
    background: var(--primary);
    border-color: var(--primary);
    color: #ffffff;
    transform: translateY(-1px);
}

.view-btn .btn-icon {
    width: 14px;
    height: 14px;
    color: inherit;
}

/* --- 7. MOBILE DEVICE OPTIMIZATIONS --- */
@media(max-width: 768px){
    .container {
        padding: 100px 20px 40px;
    }
    .page-title {
        font-size: 30px;
    }
}
</style>

</head>

<body>

<jsp:include page="admin-header.jsp"/>

<main class="container">
    
    <header class="page-header">
        <h1 class="page-title">Manage Users</h1>
        <p class="page-subtitle">View consumer registrations, profile vectors, and historic active order pipelines.</p>
    </header>

    <div class="table-responsive-wrapper">
        <table class="user-dashboard-table">
            <thead>
                <tr>
                    <th>Identity</th>
                    <th>Email Address</th>
                    <th>Account Position</th>
                    <th>Primary Address Location</th>
                    <th style="text-align: right;">Actions</th>
                </tr>
            </thead>
            <tbody>
            <%
            if(users != null && !users.isEmpty()){
                for(User u : users){
                    String roleClass = u.getRole() != null ? u.getRole().toLowerCase() : "customer";
                    String firstLetter = u.getUserName() != null && !u.getUserName().isEmpty() ? u.getUserName().substring(0,1).toUpperCase() : "?";
            %>
                <tr>
                    <td>
                        <div class="user-profile-identity">
                            <div class="user-avatar-mini"><%= firstLetter %></div>
                            <div style="display: flex; flex-direction: column; gap: 2px;">
                                <span class="user-meta-name"><%= u.getUserName() %></span>
                                <span class="user-id-tag">ID: #<%= u.getUserId() %></span>
                            </div>
                        </div>
                    </td>

                    <td>
                        <span class="email-txt"><%= u.getEmail() %></span>
                    </td>

                    <td>
                        <span class="role-badge <%= roleClass %>">
                            <%= u.getRole() %>
                        </span>
                    </td>

                    <td>
                        <div class="address-txt" title="<%= u.getAddress() %>">
                            <%= u.getAddress() %>
                        </div>
                    </td>

                    <td style="text-align: right;">
                        <a class="view-btn" href="<%=request.getContextPath()%>/admin/user-orders?userId=<%=u.getUserId()%>">
                            <svg class="btn-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                            <span>View Orders</span>
                        </a>
                    </td>
                </tr>
            <%
                }
            } else {
            %>
                <tr>
                    <td colspan="5" style="text-align: center; padding: 40px; color: var(--text-muted);">
                        No user registrations found matching parameters.
                    </td>
                </tr>
            <%
            }
            %>
            </tbody>
        </table>
    </div>

</main>

</body>
</html>