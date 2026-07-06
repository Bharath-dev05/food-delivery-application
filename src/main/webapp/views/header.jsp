<%@ page import="com.tap.model.User" %>

<%
User user = (User)session.getAttribute("loggedInUser");
if (user == null) {
    response.sendRedirect("views/login.jsp");
    return;
} 
%>

<style>
    /* Reset alignment patch for layout consistency */
    .header-wrapper * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    }

    /* Glassmorphic Fixed Header Container */
    .header {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 75px;

        display: flex;
        justify-content: space-between;
        align-items: center;

        padding: 0 40px;
        
        /* Glassmorphism core recipe: translucent background + blur + thin specular border */
        background: rgba(17, 24, 39, 0.65);
        backdrop-filter: blur(16px);
        -webkit-backdrop-filter: blur(16px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.06);
        
        z-index: 1000;
        box-shadow: 0 4px 30px rgba(0, 0, 0, 0.2);
    }

    /* Logo Styling */
    .logo a {
        text-decoration: none;
        font-size: 26px;
        font-weight: 800;
        color: #ffffff;
        letter-spacing: -0.5px;
        transition: color 0.3s ease;
    }

    .logo-dot {
        color: #f97316;
    }

    /* Nav Links Styling */
    .nav-links {
        display: flex;
        gap: 32px;
    }

    .nav-links a {
        position: relative;
        text-decoration: none;
        color: #d1d5db; /* Brightened slightly for better readability against glass blur */
        font-weight: 500;
        font-size: 15px;
        transition: color 0.25s ease;
        padding: 8px 0;
    }

    .nav-links a:hover {
        color: #f97316;
    }

    /* Dynamic underline indicator under nav links on hover */
    .nav-links a::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 0;
        width: 0;
        height: 2px;
        background: #f97316;
        transition: width 0.25s ease;
    }

    .nav-links a:hover::after {
        width: 100%;
    }

    /* User Profile Pill Layout */
    .user-profile {
        position: relative;
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 6px 14px;
        border-radius: 50px;
        background: rgba(31, 41, 55, 0.6);
        border: 1px solid rgba(255, 255, 255, 0.05);
        cursor: pointer;
        transition: all 0.2s ease;
    }

    .user-profile:hover {
        background: rgba(39, 49, 66, 0.8);
        border-color: rgba(249, 115, 22, 0.3);
    }

    .avatar {
        width: 38px;
        height: 38px;
        border-radius: 50%;
        background: #f97316;
        color: white;

        display: flex;
        justify-content: center;
        align-items: center;
        font-weight: 700;
        font-size: 15px;
        box-shadow: 0 0 10px rgba(249, 115, 22, 0.2);
    }

    .user-details {
        display: flex;
        flex-direction: column;
        padding-right: 4px;
    }

    .username {
        color: #f3f4f6;
        font-size: 14px;
        font-weight: 600;
        line-height: 1.2;
    }

    .role {
        color: #9ca3af;
        font-size: 11px;
        font-weight: 400;
        margin-top: 2px;
    }

    /* Dropdown Menu Box Container (Matches Glass Theme) */
    .dropdown {
        opacity: 0;
        visibility: hidden;
        transform: translateY(10px);
        
        position: absolute;
        top: 58px;
        right: 0;
        min-width: 190px;

        background: rgba(31, 41, 55, 0.85);
        backdrop-filter: blur(12px);
        -webkit-backdrop-filter: blur(12px);
        border: 1px solid rgba(255, 255, 255, 0.08);
        border-radius: 12px;
        overflow: hidden;

        box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.5);
        transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
    }

    /* Hover Bridge Extension: Keeps the dropdown open seamlessly when moving cursor down */
    .user-profile::after {
        content: '';
        position: absolute;
        bottom: -15px;
        right: 0;
        width: 100%;
        height: 15px;
    }

    .user-profile:hover .dropdown {
        opacity: 1;
        visibility: visible;
        transform: translateY(0);
    }

    /* Dropdown Individual Links */
    .dropdown a {
        display: block;
        padding: 12px 18px;
        font-size: 14px;
        font-weight: 500;
        text-decoration: none;
        color: #d1d5db;
        transition: all 0.2s ease;
    }

    .dropdown a:hover {
        background: rgba(249, 115, 22, 0.15);
        color: #ffffff;
        padding-left: 22px; /* Smooth slide-to-right effect on item hover */
    }

    /* Explicit Danger/Destructive style for Logout link */
    .dropdown a.logout-btn {
        border-top: 1px solid rgba(255, 255, 255, 0.05);
        color: #fca5a5;
    }

    .dropdown a.logout-btn:hover {
        background: rgba(239, 68, 68, 0.2);
        color: #ffffff;
    }
</style>

<div class="header-wrapper">
    <header class="header">
        
        <div class="logo">
            <a href="${pageContext.request.contextPath}/views/home.jsp">
                FreshFare<span class="logo-dot">.</span>
            </a>
        </div>

        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/restaurants">Restaurants</a>
            <a href="${pageContext.request.contextPath}/views/cart.jsp">Cart</a>
            <a href="${pageContext.request.contextPath}/ViewOrderServlet">Orders</a>
        </nav>

        <% if(user != null) { %>
        <div class="user-profile">
            <div class="avatar">
                <%= user.getUserName().substring(0,1).toUpperCase() %>
            </div>

            <div class="user-details">
                <span class="username"><%= user.getUserName() %></span>
                <span class="role"><%= user.getRole() %></span>
            </div>

            <div class="dropdown">
                <a href="${pageContext.request.contextPath}/ProfileServlet">Profile</a>
                <a href="${pageContext.request.contextPath}/ViewOrderServlet">My Orders</a>
                <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn">Logout</a>
            </div>
        </div>
        <% } %>
        
    </header>
</div>