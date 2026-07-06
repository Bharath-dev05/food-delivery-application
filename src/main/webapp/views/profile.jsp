
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User"%>

<%
User user = (User)request.getAttribute("user");
if(user == null){
    response.sendRedirect(request.getContextPath() + "/views/login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Profile | FreshFare</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
    /* Reset & Deep Dark Theme Base */
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: 'Cabinet Grotesk', system-ui, -apple-system, sans-serif;
    }

    body {
        background-color: #0b0f19;
        color: #f3f4f6;
        min-height: 100vh;
    }

    .container {
        max-width: 1200px;
        margin: 140px auto 80px;
        padding: 0 24px;
    }

    /* Modern Asymmetric Grid Engine */
    .profile-grid {
        display: grid;
        grid-template-columns: 1fr 1.8fr;
        gap: 32px;
        align-items: start;
    }

    /* Left Pane: Identity Focus Card */
    .identity-card {
        background: #111827;
        border: 1px solid rgba(255, 255, 255, 0.05);
        border-radius: 24px;
        padding: 40px;
        text-align: center;
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
    }

    .avatar-ring {
        position: relative;
        width: 120px;
        height: 120px;
        margin: 0 auto 24px;
        background: linear-gradient(135deg, #f97316 0%, #ea580c 100%);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 4px;
    }

    .avatar-inner {
        width: 100%;
        height: 100%;
        background: #111827;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 42px;
        font-weight: 900;
        color: #ffffff;
    }

    .identity-card h1 {
        font-size: 26px;
        font-weight: 800;
        color: #ffffff;
        letter-spacing: -0.5px;
        margin-bottom: 6px;
    }

    .role-badge {
        display: inline-block;
        background: rgba(249, 115, 22, 0.1);
        border: 1px solid rgba(249, 115, 22, 0.2);
        color: #f97316;
        padding: 4px 14px;
        border-radius: 50px;
        font-size: 13px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        margin-bottom: 32px;
    }

    /* Action Links Stack */
    .actions-stack {
        display: flex;
        flex-direction: column;
        gap: 12px;
    }

    .btn {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        padding: 14px;
        border-radius: 14px;
        font-size: 15px;
        font-weight: 700;
        text-decoration: none;
        transition: all 0.25s ease;
        width: 100%;
    }

    .btn-primary {
        background: #f97316;
        color: #ffffff;
    }

    .btn-primary:hover {
        background: #ea580c;
        box-shadow: 0 10px 20px rgba(249, 115, 22, 0.15);
    }

    .btn-secondary {
        background: rgba(255, 255, 255, 0.03);
        border: 1px solid #1f2937;
        color: #e5e7eb;
    }

    .btn-secondary:hover {
        background: rgba(255, 255, 255, 0.06);
        border-color: #4b5563;
    }

    /* Right Pane: Ledger Metrics Canvas */
    .ledger-canvas {
        background: #111827;
        border: 1px solid rgba(255, 255, 255, 0.05);
        border-radius: 24px;
        padding: 40px;
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
    }

    .ledger-canvas h2 {
        font-size: 20px;
        font-weight: 800;
        color: #ffffff;
        margin-bottom: 24px;
        letter-spacing: -0.3px;
    }

    .data-matrix {
        display: flex;
        flex-direction: column;
        gap: 16px;
    }

    .data-row {
        background: rgba(31, 41, 55, 0.3);
        border: 1px solid #1f2937;
        border-radius: 16px;
        padding: 20px 24px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        transition: all 0.25s ease;
    }

    .data-row:hover {
        background: #151d30;
        border-color: rgba(249, 115, 22, 0.3);
    }

    .data-meta {
        display: flex;
        align-items: center;
        gap: 16px;
    }

    .icon-wrapper {
        width: 40px;
        height: 40px;
        background: rgba(255, 255, 255, 0.02);
        border: 1px solid #1f2937;
        border-radius: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        color: #9ca3af;
        transition: all 0.25s ease;
    }

    .data-row:hover .icon-wrapper {
        color: #f97316;
        background: rgba(249, 115, 22, 0.05);
        border-color: rgba(249, 115, 22, 0.2);
    }

    .label-stack {
        display: flex;
        flex-direction: column;
        gap: 2px;
    }

    .data-label {
        font-size: 12px;
        font-weight: 700;
        color: #6b7280;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .data-value {
        font-size: 16px;
        font-weight: 600;
        color: #ffffff;
    }

    /* Layout Adaptations */
    @media (max-width: 992px) {
        .profile-grid { grid-template-columns: 1fr; gap: 24px; }
        .container { margin-top: 100px; }
    }

    @media (max-width: 576px) {
        .container { padding: 0 16px; }
        .identity-card, .ledger-canvas { padding: 24px; border-radius: 20px; }
        .data-row { flex-direction: column; align-items: flex-start; gap: 12px; }
    }
</style>
</head>

<body>

<jsp:include page="header.jsp"/>

<div class="container">
    <div class="profile-grid">
        
        <!-- LEFT: Identity Info Column -->
        <div class="identity-card">
            <div class="avatar-ring">
                <div class="avatar-inner">
                    <%= user.getUserName().substring(0,1).toUpperCase() %>
                </div>
            </div>
            
            <h1><%= user.getUserName() %></h1>
            <div class="role-badge"><%= user.getRole() %></div>
            
            <div class="actions-stack">
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/views/edit-profile.jsp">
                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M15.232 5.232l3.536 3.536m-2.036-5.036a2.5 2.5 0 113.536 3.536L6.5 21.036H3v-3.572L16.732 3.732z"></path>
                    </svg>
                    Edit Profile
                </a>
                
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/restaurants">
                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
                    </svg>
                    Browse Restaurants
                </a>
            </div>
        </div>

        <!-- RIGHT: Core Ledger Details Canvas -->
        <div class="ledger-canvas">
            <h2>Account Parameters</h2>
            
            <div class="data-matrix">
                <div class="data-row">
                    <div class="data-meta">
                        <div class="icon-wrapper">
                            <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                            </svg>
                        </div>
                        <div class="label-stack">
                            <span class="data-label">Full Name</span>
                            <span class="data-value"><%= user.getUserName() %></span>
                        </div>
                    </div>
                </div>

                <div class="data-row">
                    <div class="data-meta">
                        <div class="icon-wrapper">
                            <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
                            </svg>
                        </div>
                        <div class="label-stack">
                            <span class="data-label">Email Address</span>
                            <span class="data-value"><%= user.getEmail() %></span>
                        </div>
                    </div>
                </div>

                <div class="data-row">
                    <div class="data-meta">
                        <div class="icon-wrapper">
                            <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                                <path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                            </svg>
                        </div>
                        <div class="label-stack">
                            <span class="data-label">Delivery Address</span>
                            <span class="data-value"><%= user.getAddress() %></span>
                        </div>
                    </div>
                </div>

                <div class="data-row">
                    <div class="data-meta">
                        <div class="icon-wrapper">
                            <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                            </svg>
                        </div>
                        <div class="label-stack">
                            <span class="data-label">Member Since</span>
                            <span class="data-value"><%= user.getCreatedDate() %></span>
                        </div>
                    </div>
                </div>

                <div class="data-row">
                    <div class="data-meta">
                        <div class="icon-wrapper">
                            <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                        </div>
                        <div class="label-stack">
                            <span class="data-label">Last Session Activity</span>
                            <span class="data-value"><%= user.getLastLoginDate() %></span>
                        </div>
                    </div>
                </div>
            </div>
            
        </div>
        
    </div>
</div>

</body>
</html>