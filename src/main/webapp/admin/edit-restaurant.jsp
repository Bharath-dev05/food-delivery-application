<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Restaurant" %>

<%
Restaurant restaurant =
        (Restaurant)request.getAttribute("restaurant");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Restaurant</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/global.css">

<style>

body{
    background:var(--bg);
    color:white;
    padding:40px;
}

.container{
    max-width:700px;
    margin:auto;
    background:var(--card);
    padding:40px;
    border-radius:20px;
}

h1{
    margin-bottom:30px;
}

.form-group{
    margin-bottom:20px;
}

label{
    display:block;
    margin-bottom:10px;
}

input,
textarea{
    width:100%;
    padding:14px;
    background:#1f2937;
    border:1px solid var(--border);
    border-radius:10px;
    color:white;
}

textarea{
    resize:none;
}

button{
    width:100%;
    padding:16px;
    border:none;
    border-radius:10px;
    background:var(--primary);
    color:white;
    font-size:16px;
    cursor:pointer;
}

</style>
</head>

<body>
<jsp:include page="admin-header.jsp"/>
<div class="container">

<h1>Edit Restaurant</h1>

<form action="<%=request.getContextPath()%>/UpdateRestaurantServlet"
      method="post">

    <input type="hidden"
           name="restaurantId"
           value="<%=restaurant.getRestaurantId()%>">

    <div class="form-group">
        <label>Name</label>
        <input type="text"
               name="name"
               value="<%=restaurant.getName()%>">
    </div>

    <div class="form-group">
        <label>Cuisine Type</label>
        <input type="text"
               name="cuisineType"
               value="<%=restaurant.getCuisineType()%>">
    </div>

    <div class="form-group">
        <label>Delivery Time</label>
        <input type="number"
               name="deliveryTime"
               value="<%=restaurant.getDeliveryTime()%>">
    </div>

    <div class="form-group">
        <label>Address</label>
        <textarea name="address"><%=restaurant.getAddress()%></textarea>
    </div>

    <div class="form-group">
        <label>Rating</label>
        <input type="number"
               step="0.1"
               name="rating"
               value="<%=restaurant.getRating()%>">
    </div>

    <div class="form-group">
        <label>Image URL</label>
        <input type="text"
               name="restaurantImageURL"
               value="<%=restaurant.getRestaurantImageURL()%>">
    </div>

    <button type="submit">
        Update Restaurant
    </button>

</form>

</div>

</body>
</html>