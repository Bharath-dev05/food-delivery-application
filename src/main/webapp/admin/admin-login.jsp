<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/global.css">

<style>

body{
    background:var(--bg);
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}

.login-container{
    width:100%;
    max-width:500px;
}

.login-card{
    background:var(--card);
    border:1px solid var(--border);
    border-radius:20px;
    padding:50px;
    box-shadow:0 10px 30px rgba(0,0,0,.25);
}

.admin-badge{
    width:80px;
    height:80px;
    margin:0 auto 20px;
    border-radius:50%;
    background:var(--primary);
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:36px;
}

.login-card h1{
    text-align:center;
    font-size:38px;
    margin-bottom:10px;
}

.subtitle{
    text-align:center;
    color:var(--text-muted);
    margin-bottom:40px;
}

.form-group{
    margin-bottom:25px;
}

.form-group label{
    display:block;
    margin-bottom:10px;
    color:var(--text-muted);
    font-weight:500;
}

.form-group input{
    width:100%;
    padding:16px;
    border-radius:12px;
    border:1px solid var(--border);
    background:var(--card-light);
    color:white;
    font-size:15px;
}

.form-group input:focus{
    outline:none;
    border-color:var(--primary);
}

.login-btn{
    width:100%;
    padding:16px;
    border:none;
    border-radius:12px;
    background:var(--primary);
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:.3s;
}

.login-btn:hover{
    transform:translateY(-2px);
    opacity:.9;
}

.error{
    background:rgba(255,80,80,.15);
    color:#ff7b7b;
    border:1px solid rgba(255,80,80,.3);
    padding:14px;
    border-radius:12px;
    margin-bottom:25px;
    text-align:center;
}

.back-link{
    text-align:center;
    margin-top:25px;
}

.back-link a{
    text-decoration:none;
    color:var(--primary);
}

.back-link a:hover{
    text-decoration:underline;
}

@media(max-width:768px){

    .login-card{
        padding:30px;
    }

    .login-card h1{
        font-size:30px;
    }
}

</style>

</head>

<body>

<div class="login-container">

    <div class="login-card">

        <div class="admin-badge">
            A
        </div>

        <h1>Admin Login</h1>

        <p class="subtitle">
            Restaurant Management Portal
        </p>

        <%
        String error =
        (String)request.getAttribute("error");

        if(error != null){
        %>

            <div class="error">
                <%= error %>
            </div>

        <%
        }
        %>

        <form action="${pageContext.request.contextPath}/AdminLoginServlet"
              method="post">

            <div class="form-group">

                <label>Email Address</label>

                <input type="email"
                       name="email"
                       placeholder="Enter admin email"
                       required>

            </div>

            <div class="form-group">

                <label>Password</label>

                <input type="password"
                       name="password"
                       placeholder="Enter password"
                       required>

            </div>

            <button class="login-btn"
                    type="submit">

                Login to Dashboard

            </button>

        </form>

        <div class="back-link">

            <a href="${pageContext.request.contextPath}/views/login.jsp">
                Customer Login
            </a>

        </div>

    </div>

</div>

</body>
</html>