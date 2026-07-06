<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User"%>

<%
User user = (User)session.getAttribute("loggedInUser");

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
<title>Modify Profile Credentials | FreshFare</title>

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
        max-width: 1100px;
        margin: 140px auto 80px;
        padding: 0 24px;
    }

    /* Asymmetric Structural Split Workspace Layout */
    .workspace-split {
        display: grid;
        grid-template-columns: 1.4fr 1fr;
        gap: 40px;
        align-items: start;
    }

    /* Primary Interactive Account Modification Card Form */
    .form-canvas {
        background: #111827;
        border: 1px solid rgba(255, 255, 255, 0.05);
        border-radius: 24px;
        padding: 48px;
        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
    }

    .form-canvas h1 {
        font-size: 28px;
        font-weight: 800;
        letter-spacing: -0.5px;
        color: #ffffff;
        margin-bottom: 6px;
    }

    .form-canvas .subtitle {
        font-size: 14px;
        color: #9ca3af;
        margin-bottom: 36px;
    }

    /* Custom Iconographic Form Infrastructure */
    .form-group {
        display: flex;
        flex-direction: column;
        gap: 8px;
        margin-bottom: 24px;
    }

    .form-group label {
        font-size: 13px;
        font-weight: 700;
        color: #9ca3af;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .input-wrapper {
        position: relative;
        display: flex;
        align-items: center;
    }

    .input-wrapper svg {
        position: absolute;
        left: 18px;
        color: #4b5563;
        transition: color 0.25s ease;
    }

    .input-wrapper input,
    .input-wrapper textarea {
        background: rgba(31, 41, 55, 0.4);
        border: 1px solid #1f2937;
        border-radius: 14px;
        padding: 15px 16px 15px 52px;
        color: #ffffff;
        font-size: 15px;
        font-weight: 500;
        outline: none;
        transition: all 0.25s ease;
        width: 100%;
    }

    .input-wrapper textarea {
        resize: vertical;
        min-height: 110px;
        padding-top: 15px;
    }

    /* Dynamic Translucent Micro Focus Engine */
    .input-wrapper input:focus,
    .input-wrapper textarea:focus {
        border-color: rgba(249, 115, 22, 0.5);
        background: #151d30;
        box-shadow: 0 0 0 4px rgba(249, 115, 22, 0.08);
    }

    .input-wrapper input:focus + svg,
    .input-wrapper textarea:focus + svg {
        color: #f97316;
    }

    /* Strategic CTA Action Anchors */
    .actions-panel {
        display: flex;
        align-items: center;
        gap: 16px;
        margin-top: 36px;
    }

    .btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        padding: 16px 28px;
        font-size: 15px;
        font-weight: 700;
        border-radius: 14px;
        cursor: pointer;
        text-decoration: none;
        transition: all 0.25s ease;
        border: none;
    }

    .btn-save {
        background: #f97316;
        color: #ffffff;
        flex: 1.5;
    }

    .btn-save:hover {
        background: #ea580c;
        box-shadow: 0 10px 25px rgba(249, 115, 22, 0.25);
    }

    .btn-cancel {
        background: rgba(255, 255, 255, 0.03);
        border: 1px solid #1f2937;
        color: #9ca3af;
        flex: 1;
    }

    .btn-cancel:hover {
        background: rgba(255, 255, 255, 0.06);
        color: #ffffff;
        border-color: #4b5563;
    }

    /* Right Sidebar Meta Information Display Card */
    .meta-sidebar {
        background: linear-gradient(135deg, #111827 0%, #0e1424 100%);
        border: 1px solid rgba(255, 255, 255, 0.04);
        border-radius: 24px;
        padding: 40px;
    }

    .meta-sidebar h3 {
        font-size: 18px;
        font-weight: 800;
        color: #ffffff;
        margin-bottom: 12px;
    }

    .meta-sidebar p {
        font-size: 14px;
        color: #9ca3af;
        line-height: 1.6;
        margin-bottom: 24px;
    }

    .security-notice {
        background: rgba(249, 115, 22, 0.04);
        border: 1px solid rgba(249, 115, 22, 0.15);
        border-radius: 16px;
        padding: 20px;
        display: flex;
        gap: 14px;
    }

    .security-notice svg {
        color: #f97316;
        flex-shrink: 0;
    }

    .security-notice-text h4 {
        font-size: 14px;
        font-weight: 700;
        color: #ffffff;
        margin-bottom: 4px;
    }

    .security-notice-text p {
        font-size: 13px;
        color: #9ca3af;
        line-height: 1.5;
        margin: 0;
    }

    /* Dynamic Scaling Breakpoints */
    @media (max-width: 992px) {
        .workspace-split { grid-template-columns: 1fr; gap: 24px; }
        .container { margin-top: 100px; }
    }

    @media (max-width: 576px) {
        .form-canvas { padding: 32px 20px; border-radius: 20px; }
        .actions-panel { flex-direction: column-reverse; }
        .btn { width: 100%; }
    }
</style>
</head>

<body>

<jsp:include page="header.jsp"/>

<div class="container">
    <div class="workspace-split">
        
        <!-- LEFT: Primary Interactive Account Input Field Canvas -->
        <main class="form-canvas">
            <h1>Edit Profile</h1>
            <p class="subtitle">Modify your structural delivery routes and account identities.</p>
            
            <form action="${pageContext.request.contextPath}/UpdateProfileServlet" method="post">
                
                <div class="form-group">
                    <label>Full Name</label>
                    <div class="input-wrapper">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                        </svg>
                        <input type="text" name="userName" value="<%=user.getUserName()%>" required autocomplete="name">
                    </div>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <div class="input-wrapper">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
                        </svg>
                        <input type="email" name="email" value="<%=user.getEmail()%>" required autocomplete="email">
                    </div>
                </div>

                <!-- ADDED: Contact Channel Parameter -->
                <div class="form-group">
                    <label>Phone Number</label>
                    <div class="input-wrapper">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.94.725l.548 2.2a1 1 0 01-.321.988l-1.305.98a10.582 10.582 0 004.872 4.872l.98-1.305a1 1 0 01.988-.321l2.2.548a1 1 0 01.725.94V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z"></path>
                        </svg>
                        <input type="tel" name="phoneNumber" value="<%=user.getPhoneNumber() != 0 ? user.getPhoneNumber() : ""%>" required autocomplete="tel">
                    </div>
                </div>

                <div class="form-group">
                    <label>Delivery Address Target</label>
                    <div class="input-wrapper">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" style="top: 18px;">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                            <path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                        </svg>
                        <textarea name="address" rows="4" required autocomplete="street-address"><%=user.getAddress()%></textarea>
                    </div>
                </div>

                <div class="actions-panel">
                    <a class="btn btn-cancel" href="${pageContext.request.contextPath}/ProfileServlet">
                        Cancel
                    </a>
                    <button type="submit" class="btn btn-save">
                        Save Changes
                    </button>
                </div>

            </form>
        </main>

        <!-- RIGHT: Decorative Sidebar Support Grid Canvas -->
        <aside class="meta-sidebar">
            <h3>Profile Identity Parameters</h3>
            <p>Ensure your operational communication pathways stay true so logistical couriers can map seamless transitions directly to your doorstep location variables.</p>
            
            <div class="security-notice">
                <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
                </svg>
                <div class="security-notice-text">
                    <h4>Logistical Protection Vault</h4>
                    <p>Modifications undergo micro-second system validation parameters to instantly match systemic delivery grids securely.</p>
                </div>
            </div>
        </aside>
        
    </div>
</div>

</body>
</html>