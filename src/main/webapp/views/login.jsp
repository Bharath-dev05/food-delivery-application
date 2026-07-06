<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login - Food Delivery App</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
}

body {
    background: var(--bg);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    color: white;
}

.login-container {
    width: 100%;
    max-width: 1000px;
    min-height: 600px;
    margin: 20px;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    display: flex;
    overflow: hidden;
    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.5);
}

/* Left Marketing Panel Layout */
.left-panel {
    flex: 1;
    background: linear-gradient(135deg, rgba(255, 255, 255, 0.03) 0%, rgba(255, 255, 255, 0.01) 100%);
    border-right: 1px solid var(--border);
    padding: 50px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.brand {
    font-size: 32px;
    font-weight: 800;
    letter-spacing: -1px;
    color: var(--primary);
    margin-bottom: 16px;
}

.tagline {
    font-size: 16px;
    line-height: 1.6;
    color: var(--text-muted);
    margin-bottom: 40px;
    max-width: 380px;
}

.features {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
    gap: 12px;
}

.feature-pill {
    background: var(--card-light);
    border: 1px solid var(--border);
    padding: 12px 16px;
    border-radius: 12px;
    font-size: 13px;
    font-weight: 600;
    color: white;
    display: flex;
    align-items: center;
    gap: 10px;
}

.feature-pill svg {
    color: var(--primary);
    flex-shrink: 0;
}

/* Right Interactive Form Panel Layout */
.right-panel {
    width: 440px;
    padding: 50px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    background: rgba(0, 0, 0, 0.1);
}

.form-title {
    font-size: 32px;
    font-weight: 800;
    letter-spacing: -0.5px;
    margin-bottom: 8px;
    background: linear-gradient(135deg, #ffffff 0%, #b3b3b3 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.form-subtitle {
    font-size: 14px;
    color: var(--text-muted);
    margin-bottom: 32px;
    font-weight: 500;
}

.form-group {
    margin-bottom: 24px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    color: var(--text-muted);
}

.form-group input {
    width: 100%;
    padding: 14px 16px;
    border-radius: 12px;
    border: 1px solid var(--border);
    background: var(--card-light);
    color: white;
    font-size: 15px;
    outline: none;
    transition: all 0.2s ease;
}

.form-group input:focus {
    border-color: var(--primary);
    background: rgba(255, 255, 255, 0.02);
}

.login-btn {
    width: 100%;
    padding: 16px;
    border: none;
    border-radius: 12px;
    background: var(--primary);
    color: black;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    margin-top: 8px;
    transition: opacity 0.2s, transform 0.2s;
}

.login-btn:hover {
    opacity: 0.9;
    transform: translateY(-1px);
}

.login-btn:active {
    transform: translateY(0);
}

.register-link {
    margin-top: 32px;
    text-align: center;
    font-size: 14px;
    color: var(--text-muted);
    font-weight: 500;
}

.register-link a {
    color: var(--primary);
    text-decoration: none;
    font-weight: 700;
    margin-left: 4px;
}

.register-link a:hover {
    text-decoration: underline;
}

.error {
    background: rgba(239, 68, 68, 0.1);
    border: 1px solid rgba(239, 68, 68, 0.2);
    color: #ef4444;
    padding: 12px 16px;
    border-radius: 12px;
    margin-bottom: 24px;
    font-size: 14px;
    font-weight: 600;
    text-align: center;
}

/* Responsive Adaptive Viewports */
@media (max-width: 860px) {
    .login-container {
        flex-direction: column;
        max-width: 480px;
    }
    .left-panel {
        padding: 40px;
        border-right: none;
        border-bottom: 1px solid var(--border);
    }
    .features {
        grid-template-columns: 1fr 1fr;
    }
    .right-panel {
        width: 100%;
        padding: 40px;
    }
}

@media (max-width: 480px) {
    .left-panel {
        display: none; /* Keeps the landing focus fully on mobile entry textfields */
    }
}
</style>
</head>

<body>
<div class="login-container">

    <!-- Information Left Side Column -->
    <div class="left-panel">
        <div class="brand">Fresh Fare</div>
        <div class="tagline">
            Discover premium restaurants, order your favorite meals, and experience live tracking directly to your doorstep.
        </div>

        <div class="features">
            <div class="feature-pill">
                <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                </svg>
                <span>100+ Restaurants</span>
            </div>
            
            <div class="feature-pill">
                <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
                </svg>
                <span>Fast Delivery</span>
            </div>
            
            <div class="feature-pill">
                <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z"></path>
                </svg>
                <span>Secure Payments</span>
            </div>
            
            <div class="feature-pill">
                <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                    <path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                </svg>
                <span>Live Tracking</span>
            </div>
        </div>
    </div>

    <!-- Interface Registration Input Right Side Column -->
    <div class="right-panel">
        <h1 class="form-title">Welcome Back</h1>
        <p class="form-subtitle">Login to continue ordering delicious food.</p>

        <%
        String error = (String)request.getAttribute("error");
        if(error != null){
        %>
            <div class="error">
                <%= error %>
            </div>
        <%
        }
        %>

        <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required autocomplete="username">
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required autocomplete="current-password">
            </div>

            <button class="login-btn" type="submit">
                Login
            </button>
        </form>

        <div class="register-link">
            Don't have an account?
            <a href="${pageContext.request.contextPath}/views/register.jsp">Register</a>
        </div>
    </div>

</div>
</body>
</html>