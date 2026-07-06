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
<title>FreshFare | Experience Fine Dining At Home</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
    /* Global Reset & Theme Sync */
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: 'Cabinet Grotesk', system-ui, -apple-system, sans-serif;
    }

    body {
        background-color: #0b0f19;
        color: #f3f4f6;
        overflow-x: hidden;
    }

    /* Cinematic Hero Area with Video Background Support */
    .hero-container {
        position: relative;
        width: 100%;
        height: 100vh;
        min-height: 650px;
        display: flex;
        align-items: center;
        justify-content: center;
        text-align: center;
        padding: 0 20px;
        overflow: hidden;
    }

    /* Background Video Asset Canvas */
    .hero-video-bg {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        z-index: 1;
    }

    /* Cinematic Dark Backdrop Overlay Veil for Clear Text Contrast */
    .hero-overlay-veil {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: linear-gradient(
            to bottom, 
            rgba(11, 15, 25, 0.63) 0%, 
            rgba(11, 15, 25, 0.62) 100%
        );
        z-index: 2;
    }

    /* Shifts content stack safely above background elements */
    .hero-content {
        position: relative;
        z-index: 3;
        max-width: 850px;
        margin-top: 50px;
    }

    .welcome-badge {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        background: rgba(249, 115, 22, 0.1);
        border: 1px solid rgba(249, 115, 22, 0.3);
        padding: 8px 18px;
        border-radius: 50px;
        color: #f97316;
        font-size: 14px;
        font-weight: 600;
        letter-spacing: 0.5px;
        margin-bottom: 24px;
        backdrop-filter: blur(4px);
    }

    .hero-content h1 {
        font-size: clamp(2.5rem, 5vw, 4.5rem);
        font-weight: 900;
        line-height: 1.1;
        color: #ffffff;
        letter-spacing: -1px;
        margin-bottom: 20px;
    }

    .hero-content h1 span {
        background: linear-gradient(to right, #ffffff, #f97316);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .hero-content p {
        font-size: clamp(1rem, 2vw, 1.25rem);
        color: #9ca3af;
        max-width: 600px;
        margin: 0 auto 40px auto;
        line-height: 1.6;
    }

    /* Floating Premium Search Bar */
    .search-wrapper {
        background: rgba(31, 41, 55, 0.6);
        backdrop-filter: blur(16px);
        -webkit-backdrop-filter: blur(16px);
        border: 1px solid rgba(255, 255, 255, 0.08);
        padding: 10px;
        border-radius: 100px;
        display: flex;
        align-items: center;
        max-width: 620px;
        margin: 0 auto;
        box-shadow: 0 20px 40px rgba(0,0,0,0.5);
        transition: border-color 0.3s, box-shadow 0.3s;
    }

    .search-wrapper:focus-within {
        border-color: rgba(249, 115, 22, 0.5);
        box-shadow: 0 20px 40px rgba(249, 115, 22, 0.15);
    }

    .search-wrapper input {
        flex: 1;
        background: transparent;
        border: none;
        outline: none;
        padding: 0 20px;
        color: #ffffff;
        font-size: 16px;
        font-weight: 500;
    }

    .search-wrapper input::placeholder {
        color: #6b7280;
    }

    .search-wrapper button {
        background: #f97316;
        color: #ffffff;
        border: none;
        padding: 14px 32px;
        font-size: 15px;
        font-weight: 700;
        border-radius: 100px;
        cursor: pointer;
        transition: transform 0.2s, background-color 0.2s;
    }

    .search-wrapper button:hover {
        background: #ea580c;
        transform: scale(1.02);
    }

    /* Core Section Containers */
    .section-container {
        padding: 90px 40px;
        max-width: 1300px;
        margin: 0 auto;
    }

    .section-header {
        margin-bottom: 40px;
    }

    .section-title {
        font-size: 36px;
        font-weight: 900;
        color: #ffffff;
        letter-spacing: -1px;
    }

    .section-subtitle {
        font-size: 15px;
        color: #9ca3af;
        margin-top: 6px;
    }

    /* FIXED BENTO GRID: Symmetrical 12-Column Matrix Layout */
    .cuisine-matrix {
        display: grid;
        grid-template-columns: repeat(12, 1fr);
        gap: 20px;
        width: 100%;
    }

    .matrix-box {
        background: #111827;
        border: 1px solid #1f2937;
        border-radius: 20px;
        padding: 30px;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        min-height: 180px;
        cursor: pointer;
        transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
    }

    /* Top Row Layout Calculations (3 elements * 4 columns = 12 total spans) */
    .matrix-box.span-4 { 
        grid-column: span 4; 
    }
    
    /* Bottom Row Layout Calculations (2 elements * 6 columns = 12 total spans) */
    .matrix-box.span-6 { 
        grid-column: span 6; 
    }

    .matrix-box:hover {
        background: #161f33;
        border-color: #f97316;
        transform: translateY(-4px);
        box-shadow: 0 10px 30px rgba(249, 115, 22, 0.05);
    }

    .matrix-icon {
        width: 44px;
        height: 44px;
        background: rgba(249, 115, 22, 0.1);
        color: #f97316;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin-bottom: 24px;
        transition: transform 0.3s ease;
    }

    .matrix-box:hover .matrix-icon {
        transform: scale(1.1);
    }

    .matrix-box h3 {
        font-size: 18px;
        font-weight: 700;
        color: white;
    }

    /* Split Showcase for Privileges */
    .split-showcase {
        display: grid;
        grid-template-columns: 1fr 1.4fr;
        gap: 40px;
        align-items: center;
    }

    .showcase-banner {
        background: linear-gradient(135deg, #f97316 0%, #ea580c 100%);
        padding: 50px;
        border-radius: 28px;
        color: #000000;
    }

    .showcase-banner h3 {
        font-size: 40px;
        font-weight: 900;
        line-height: 1.1;
        margin-bottom: 16px;
    }

    .showcase-banner p {
        font-size: 16px;
        font-weight: 600;
        opacity: 0.9;
    }

    .perk-stack {
        display: flex;
        flex-direction: column;
        gap: 16px;
    }

    .perk-row {
        background: #111827;
        border: 1px solid #1f2937;
        padding: 24px;
        border-radius: 16px;
        display: flex;
        gap: 20px;
        align-items: flex-start;
    }

    .perk-badge {
        background: rgba(255, 255, 255, 0.03);
        border: 1px solid rgba(255, 255, 255, 0.08);
        padding: 6px 12px;
        border-radius: 8px;
        font-size: 12px;
        font-weight: 700;
        color: #f97316;
        white-space: nowrap;
    }

    .perk-text h4 {
        font-size: 16px;
        font-weight: 700;
        color: white;
        margin-bottom: 4px;
    }

    .perk-text p {
        font-size: 14px;
        color: #9ca3af;
    }

    /* Row Portals for Navigation */
    .portal-rows {
        display: flex;
        flex-direction: column;
        gap: 14px;
    }

    .portal-link-row {
        background: #111827;
        border: 1px solid #1f2937;
        padding: 24px 32px;
        border-radius: 16px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        text-decoration: none;
        transition: all 0.25s ease;
    }

    .portal-link-row:hover {
        background: #151d30;
        border-color: rgba(255, 255, 255, 0.15);
        transform: scale(1.005);
    }

    .portal-details h3 {
        font-size: 20px;
        font-weight: 700;
        color: white;
        margin-bottom: 4px;
    }

    .portal-details p {
        font-size: 14px;
        color: #9ca3af;
    }

    .portal-arrow {
        width: 48px;
        height: 48px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.02);
        border: 1px solid #1f2937;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s;
    }

    .portal-link-row:hover .portal-arrow {
        background: #f97316;
        color: white;
        border-color: #f97316;
        transform: translateX(4px);
    }

    /* Responsive Adaptation Breakpoints */
    @media (max-width: 992px) {
        .cuisine-matrix { grid-template-columns: repeat(6, 1fr); }
        .matrix-box.span-4 { grid-column: span 2; }
        .matrix-box.span-6 { grid-column: span 3; }
        .split-showcase { grid-template-columns: 1fr; }
    }

    @media (max-width: 768px) {
        .section-container { padding: 60px 20px; }
        .search-wrapper { flex-direction: column; border-radius: 20px; padding: 15px; gap: 12px;}
        .search-wrapper input { padding: 10px 0; width: 100%; text-align: center; }
        .search-wrapper button { width: 100%; }
        .cuisine-matrix { grid-template-columns: 1fr; }
        .matrix-box.span-4, .matrix-box.span-6 { grid-column: span 1; }
        .portal-link-row { flex-direction: column; align-items: flex-start; gap: 16px; }
        .portal-arrow { align-self: flex-end; }
    }
</style>
</head>

<body>

<jsp:include page="header.jsp"/>

<!-- HERO SECTION -->
<main class="hero-container">
    <video class="hero-video-bg" autoplay loop muted playsinline>
        <source src="${pageContext.request.contextPath}/videos/bg-video-2.mp4" type="video/mp4">
        Your browser does not support the video tag.
    </video>

    <div class="hero-overlay-veil"></div>
    
    <div class="hero-content">
        <div class="welcome-badge">
            <span>Welcome back, <%= user.getUserName() %></span>
        </div>
        
        <h1>Craving Something <span>Extraordinary?</span></h1>
        <p>Skip the kitchen hassle. Explore and order from premium culinary masters right around your neighborhood.</p>
        
        <form class="search-wrapper" action="${pageContext.request.contextPath}/restaurants" method="GET">
            <input type="text" name="search" placeholder="Enter a restaurant name, dish or kitchen cuisine...">
            <button type="submit">Find Food</button>
        </form>
    </div>
</main>

<!-- CATEGORIES SECTION: Re-built Symmetrical 12-Column Grid Fix -->
<section class="section-container">
    <div class="section-header">
        <h2 class="section-title">In The Mood For</h2>
        <p class="section-subtitle">Select a targeted kitchen track to find exactly what you are craving.</p>
    </div>
    
    <div class="cuisine-matrix">
        <!-- Row 1: 3 Items x 4 Grid Spans = 12 total -->
        <div class="matrix-box span-4">
            <div class="matrix-icon">
                <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                </svg>
            </div>
            <h3>Gourmet Pizza</h3>
        </div>

        <div class="matrix-box span-4">
            <div class="matrix-icon">
                <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M21 15.546c-.523 0-1.046.151-1.5.454a2.704 2.704 0 01-3 0 2.704 2.704 0 00-3 0 2.704 2.704 0 01-3 0 2.704 2.704 0 00-3 0 2.704 2.704 0 01-3 0 2.701 2.701 0 00-1.5-.454M3 12h18M5 12a7 7 0 1114 0H5z"></path>
                </svg>
            </div>
            <h3>Smash Burgers</h3>
        </div>

        <div class="matrix-box span-4">
            <div class="matrix-icon">
                <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 3v1m0 16v1m9-9h-1M4 12H3m15.364-6.364l-.707.707M6.343 17.657l-.707.707m12.728 0l-.707-.707M6.343 6.343l-.707-.707M12 8a4 4 0 100 8 4 4 0 000-8z"></path>
                </svg>
            </div>
            <h3>Wok & Noodles</h3>
        </div>

        <!-- Row 2: 2 Items x 6 Grid Spans = 12 total -->
        <div class="matrix-box span-6">
            <div class="matrix-icon">
                <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z"></path>
                </svg>
            </div>
            <h3>Heritage Curry</h3>
        </div>

        <div class="matrix-box span-6">
            <div class="matrix-icon">
                <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 3v4M3 5h4M6 17v4m-2-2h4m5-16l2.286 6.857L21 12l-5.714 2.143L13 21l-2.286-6.857L5 12l5.714-2.143L13 3z"></path>
                </svg>
            </div>
            <h3>Organic Greens & Bowls</h3>
        </div>
    </div>
</section>

<!-- PRIVILEGES SECTION -->
<section class="section-container" style="background: #0e1424; width: 100vw; max-width: none; margin-left: calc(-50vw + 50%);">
    <div class="section-container" style="padding-top: 0; padding-bottom: 0;">
        <div class="split-showcase">
            <div class="showcase-banner">
                <h3>Member<br>Privileges</h3>
                <p>Exclusive benefits curated directly for your account tier metrics.</p>
            </div>
            
            <div class="perk-stack">
                <div class="perk-row">
                    <div class="perk-badge">50% OFF</div>
                    <div class="perk-text">
                        <h4>Inaugural Reward Scales</h4>
                        <p>Unlock elite tier welcoming values tailored completely for your inaugural dynamic platform order.</p>
                    </div>
                </div>
                
                <div class="perk-row">
                    <div class="perk-badge">ZERO FEE</div>
                    <div class="perk-text">
                        <h4>White Glove Logistics</h4>
                        <p>Complimentary white-glove doorstep couriers unlocked automatically on values over ₹499.</p>
                    </div>
                </div>
                
                <div class="perk-row">
                    <div class="perk-badge">LUXE PACK</div>
                    <div class="perk-text">
                        <h4>Weekend Fine Drops</h4>
                        <p>Special premium culinary drops with structural dynamic savings scales slicing off up to ₹200.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- NAVIGATION SECTION -->
<section class="section-container">
    <div class="section-header">
        <h2 class="section-title">Navigation Portals</h2>
        <p class="section-subtitle">Quick terminal links to manage your application tasks.</p>
    </div>
    
    <div class="portal-rows">
        <a class="portal-link-row" href="${pageContext.request.contextPath}/restaurants">
            <div class="portal-details">
                <h3>The Dining Hub</h3>
                <p>Filter through open fine dining choices, neighborhood favorites, and tracking metrics instantly.</p>
            </div>
            <div class="portal-arrow">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7"></path>
                </svg>
            </div>
        </a>

        <a class="portal-link-row" href="${pageContext.request.contextPath}/ViewCartServlet">
            <div class="portal-details">
                <h3>Your Vault Cart</h3>
                <p>Review items, add customized instructions, and configure checkout structures instantly.</p>
            </div>
            <div class="portal-arrow">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7"></path>
                </svg>
            </div>
        </a>

        <a class="portal-link-row" href="${pageContext.request.contextPath}/ViewOrderServlet">
            <div class="portal-details">
                <h3>Live Track Records</h3>
                <p>Monitor your active order pipelines or analyze historically placed favorite corporate meals.</p>
            </div>
            <div class="portal-arrow">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7"></path>
                </svg>
            </div>
        </a>
    </div>
</section>

<jsp:include page="footer.jsp"/>

</body>
</html>