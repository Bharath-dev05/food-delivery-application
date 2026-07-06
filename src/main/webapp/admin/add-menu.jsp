<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Restaurant"%>

<%
int restaurantId =
Integer.parseInt(request.getParameter("restaurantId"));
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Menu Item</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/global.css">

<style>

body{
    background:var(--bg);
    color:var(--text);
}

.container{
    max-width:700px;
    margin:120px auto;
    background:var(--card);
    padding:40px;
    border-radius:20px;
    border:1px solid var(--border);
}

h1{
    margin-bottom:30px;
    text-align:center;
}

.form-group{
    margin-bottom:20px;
}

label{
    display:block;
    margin-bottom:8px;
    font-weight:600;
}

input,
textarea,
select{
    width:100%;
    padding:14px;
    border-radius:12px;
    border:1px solid var(--border);
    background:var(--card-light);
    color:white;
}

textarea{
    resize:none;
}

.checkbox{
    display:flex;
    gap:10px;
    align-items:center;
}

.checkbox input{
    width:auto;
}

.submit-btn{
    width:100%;
    padding:16px;
    border:none;
    border-radius:12px;
    background:var(--primary);
    color:white;
    font-size:16px;
    cursor:pointer;
}

.submit-btn:hover{
    opacity:.9;
}

</style>

</head>

<body>

<jsp:include page="admin-header.jsp"/>
<div class="container">

<h1>Add Menu Item</h1>

<form action="${pageContext.request.contextPath}/AddMenuServlet"
      method="post">

       <input type="hidden"
           name="restaurantId"
           value="<%= restaurantId %>">
           
    <div class="form-group">
        <label>Item Name</label>
        <input type="text"
               name="itemName"
               required>
    </div>

    <div class="form-group">
        <label>Description</label>
        <textarea rows="4"
                  name="description"></textarea>
    </div>

    <div class="form-group">
        <label>Price</label>
        <input type="number"
               step="0.01"
               name="price"
               required>
    </div>

    <div class="form-group">
    <label>Category</label>
    <select name="category">
        <option>Pizza</option>
        <option>Burger</option>
        <option>Chinese</option>
        <option>Indian</option>
        <option>Beverages</option>
        <option>Desserts</option>
        
        <option>Appetizers</option>
        <option>Sandwiches & Wraps</option>
        <option>Salads & Soups</option>
        <option>Biryani & Rice</option>
        <option>Main Course</option>
        <option>Healthy & Vegan</option>
        <option>Bakery & Cakes</option>
        <option>Sides & Extras</option>
        
        <option>Buckets & Sharing Meals</option>
        <option>Combos & Value Meals</option>
        <option>Fried Chicken</option>
        <option>Tenders & Nuggets</option>
        <option>Wings</option>
        <option>Burgers & Sandwiches</option>
        
        <option>Sides & Snacks</option>
        <option>Dips & Sauces</option>
        
    </select>
</div>

    <div class="form-group">
        <label>Image URL</label>
        <input type="text"
               name="menuImageURL">
    </div>

    <div class="checkbox">

        <input type="checkbox"
               name="isAvailable"
               checked>

        <label>Available</label>

    </div>

    <br>

    <button class="submit-btn">
        Add Menu Item
    </button>

</form>

</div>

</body>
</html>