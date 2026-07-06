<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Account | FreshFare</title>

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
        display: flex;
        align-items: center;
        justify-content: center;
        min-height: 100vh;
        padding: 20px;
    }

    /* Asymmetric Split Layout Wrapper */
    .split-wrapper {
        display: flex;
        background: #111827;
        border: 1px solid rgba(255, 255, 255, 0.05);
        border-radius: 28px;
        width: 100%;
        max-width: 1040px;
        min-height: 680px;
        overflow: hidden;
        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.6);
    }

    /* Left Pane: Brand Sidebar Card */
    .brand-side {
        flex: 1;
        background: linear-gradient(135deg, #1e1b4b 0%, #0f172a 100%);
        position: relative;
        padding: 60px;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        overflow: hidden;
    }

    .brand-side::before {
        content: '';
        position: absolute;
        top: -20%;
        right: -20%;
        width: 300px;
        height: 300px;
        background: radial-gradient(circle, rgba(249, 115, 22, 0.15) 0%, transparent 70%);
        filter: blur(40px);
    }

    .logo h1 {
        font-size: 32px;
        font-weight: 900;
        letter-spacing: -0.5px;
        background: linear-gradient(to right, #ffffff, #f97316);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .brand-pitch h2 {
        font-size: 40px;
        font-weight: 900;
        line-height: 1.2;
        color: #ffffff;
        margin-bottom: 16px;
    }

    .brand-pitch h2 span {
        color: #f97316;
    }

    .brand-pitch p {
        color: #9ca3af;
        font-size: 16px;
        line-height: 1.6;
    }

    /* Right Pane: Interactive Form Stack */
    .form-side {
        flex: 1.2;
        padding: 60px;
        display: flex;
        flex-direction: column;
        justify-content: center;
    }

    .form-side h3 {
        font-size: 24px;
        font-weight: 800;
        color: #ffffff;
        margin-bottom: 6px;
    }

    .form-side .subtitle {
        font-size: 14px;
        color: #9ca3af;
        margin-bottom: 32px;
    }

    /* Modern Styled Input Container with Iconography */
    .form-group {
        display: flex;
        flex-direction: column;
        gap: 8px;
        margin-bottom: 18px;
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
        left: 16px;
        color: #4b5563;
        transition: color 0.25s ease;
    }

    .input-wrapper input,
    .input-wrapper textarea {
        background: rgba(31, 41, 55, 0.4);
        border: 1px solid #1f2937;
        border-radius: 14px;
        padding: 14px 16px 14px 48px;
        color: #ffffff;
        font-size: 15px;
        font-weight: 500;
        outline: none;
        transition: all 0.25s ease;
        width: 100%;
    }

    .input-wrapper textarea {
        resize: none;
        padding-top: 14px;
    }

    /* Interactive Focus States */
    .input-wrapper input:focus,
    .input-wrapper textarea:focus {
        border-color: rgba(249, 115, 22, 0.5);
        background: #151d30;
        box-shadow: 0 0 0 4px rgba(249, 115, 22, 0.08);
    }

    .input-wrapper input:focus + svg,
    .input-wrapper textarea:focus ~ svg,
    .input-wrapper input:focus ~ svg {
        color: #f97316;
    }

    /* Primary Action Call Button */
    .register-btn {
        background: #f97316;
        color: #ffffff;
        border: none;
        width: 100%;
        padding: 16px;
        font-size: 16px;
        font-weight: 700;
        border-radius: 14px;
        cursor: pointer;
        margin-top: 10px;
        transition: all 0.25s ease;
    }

    .register-btn:hover {
        background: #ea580c;
        box-shadow: 0 10px 25px rgba(249, 115, 22, 0.25);
    }

    /* Login Redirection Footer link */
    .login-link {
        text-align: center;
        margin-top: 24px;
        font-size: 14px;
        color: #9ca3af;
    }

    .login-link a {
        color: #f97316;
        text-decoration: none;
        font-weight: 600;
        margin-left: 4px;
        transition: color 0.2s;
    }

    .login-link a:hover {
        color: #ea580c;
    }

    /* Adaptive Grid View Breakpoints */
    @media (max-width: 992px) {
        .brand-side { display: none; }
        .split-wrapper { max-width: 540px; }
        .form-side { padding: 40px; }
    }

    @media (max-width: 576px) {
        .form-side { padding: 32px 20px; }
        .split-wrapper { border-radius: 20px; }
    }
</style>
</head>

<body>

<div class="split-wrapper">

    <!-- LEFT SIDEBAR: Brand Visual Canvas -->
    <div class="brand-side">
        <div class="logo">
            <h1>Fresh Fare</h1>
        </div>
        <div class="brand-pitch">
            <h2>Taste the<br>Extraordinary <span>Home.</span></h2>
            <p>Join our premium network of neighborhood food connoisseurs. Get access to top culinary talent instantly.</p>
        </div>
        <div class="brand-footer" style="font-size: 12px; color: #4b5563;">
            &copy; 2026 FreshFare Global Logistics.
        </div>
    </div>

    <!-- RIGHT SIDEBAR: High Performance Input Stack -->
    <div class="form-side">
        <h3>Create Account</h3>
        <p class="subtitle">Get set up in less than a minute</p>

        <form action="${pageContext.request.contextPath}/RegisterServlet" method="post">

            <div class="form-group">
                <label>Full Name</label>
                <div class="input-wrapper">
                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                    </svg>
                    <input type="text" name="userName" required autocomplete="name" placeholder="John Doe">
                </div>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <div class="input-wrapper">
                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
                    </svg>
                    <input type="email" name="email" required autocomplete="email" placeholder="john@example.com">
                </div>
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <div class="input-wrapper">
                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.94.725l.548 2.2a1 1 0 01-.321.988l-1.305.98a10.582 10.582 0 004.872 4.872l.98-1.305a1 1 0 01.988-.321l2.2.548a1 1 0 01.725.94V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z"></path>
                    </svg>
                    <input type="tel" name="phoneNumber" required autocomplete="tel" placeholder="+91 XXXXX XXXXX">
                </div>
            </div>

            <div class="form-group">
                <label>Password</label>
                <div class="input-wrapper">
                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"></path>
                    </svg>
                    <input type="password" name="password" required autocomplete="new-password" placeholder="••••••••">
                </div>
            </div>

            <div class="form-group">
                <label>Delivery Address</label>
                <div class="input-wrapper">
                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" style="top: 16px;">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                    </svg>
                    <textarea name="address" rows="3" required autocomplete="street-address" placeholder="Enter your full doorstep delivery address..."></textarea>
                </div>
            </div>

            <input type="hidden" name="role" value="customer">

            <button class="register-btn" type="submit">
                Create Account
            </button>

        </form>

        <div class="login-link">
            Already have an account?
            <a href="${pageContext.request.contextPath}/views/login.jsp">Login</a>
        </div>
    </div>

</div>

</body>
</html>