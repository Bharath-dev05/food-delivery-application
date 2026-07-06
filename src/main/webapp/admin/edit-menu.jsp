<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Menu" %>

<%
Menu menu = (Menu) request.getAttribute("menu");

if(menu == null){
    response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Menu Item | Admin Dashboard</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
/* --- 1. CORE LAYOUT ENGINE --- */
body {
    background: var(--bg);
    color: var(--text, #ffffff);
    font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    margin: 0;
    padding: 0;
}

/* Form block offsets natively down past the fixed global top header viewports */
.container {
    max-width: 720px;
    margin: 120px auto 60px;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    padding: 40px;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
    box-sizing: border-box;
}

/* --- 2. TYPOGRAPHY HEADERS --- */
.page-title {
    font-size: 32px;
    font-weight: 800;
    letter-spacing: -0.5px;
    margin: 0 0 30px 0;
    text-align: center;
}

/* --- 3. IMMERSIVE COMPONENT MEDIA PREVIEW --- */
.image-preview-wrapper {
    width: 100%;
    position: relative;
    margin-bottom: 28px;
    border-radius: 16px;
    overflow: hidden;
    border: 1px solid var(--border);
}

.image-preview {
    width: 100%;
    height: 240px;
    object-fit: cover;
    display: block;
}

/* Minimal translucent information overlay plate */
.image-preview-overlay {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(to top, rgba(15, 17, 21, 0.85), transparent);
    padding: 16px 20px;
    font-size: 13px;
    font-weight: 600;
    color: var(--text-muted);
}

/* --- 4. FORM FIELDS AND CONTROL GROUPS --- */
.form-group {
    margin-bottom: 24px;
    display: flex;
    flex-direction: column;
}

label {
    display: block;
    margin-bottom: 10px;
    color: var(--text);
    font-size: 14px;
    font-weight: 700;
    letter-spacing: 0.2px;
}

input,
textarea,
select {
    width: 100%;
    padding: 14px 16px;
    border: 1px solid var(--border);
    background: rgba(255, 255, 255, 0.02);
    color: var(--text);
    border-radius: 12px;
    font-size: 15px;
    font-weight: 500;
    outline: none;
    box-sizing: border-box;
    transition: border-color 0.2s ease, background-color 0.2s ease;
}

select {
    appearance: none;
    cursor: pointer;
    background-image: url("data:image/svg+xml;charset=utf-8,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a0a7b5' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'/%3E%3C/svg%3E");
    background-repeat: no-repeat;
    background-position: right 16px center;
    background-size: 16px;
    padding-right: 40px;
}

input:focus,
textarea:focus,
select:focus {
    border-color: var(--primary);
    background: rgba(255, 255, 255, 0.04);
}

textarea {
    resize: vertical;
    min-height: 100px;
    font-family: inherit;
    line-height: 1.5;
}

/* --- 5. COMPACT INTERACTIVE CHECKBOX BADGE --- */
.checkbox-group {
    display: inline-flex;
    align-items: center;
    gap: 12px;
    margin: 8px 0 32px 0;
    cursor: pointer;
    user-select: none;
}

.checkbox-group input {
    width: 20px;
    height: 20px;
    accent-color: var(--primary);
    cursor: pointer;
    margin: 0;
    border-radius: 6px;
}

.checkbox-group label {
    margin: 0;
    cursor: pointer;
    font-weight: 600;
}

/* --- 6. BALANCED BUTTON INTERACTION SUITE --- */
.button-group {
    display: flex;
    gap: 16px;
}

.btn {
    flex: 1;
    padding: 15px;
    border-radius: 12px;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    border: 1px solid transparent;
    transition: all 0.2s ease;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    text-decoration: none;
    box-sizing: border-box;
}

.update-btn {
    background: var(--primary);
    color: #ffffff;
}

.update-btn:hover {
    filter: brightness(1.1);
    transform: translateY(-1px);
}

.cancel-btn {
    background: rgba(255, 255, 255, 0.04);
    border-color: var(--border);
    color: var(--text-muted);
}

.cancel-btn:hover {
    background: rgba(255, 255, 255, 0.08);
    color: var(--text);
}

.btn-icon {
    width: 16px;
    height: 16px;
    color: inherit;
}

/* --- 7. RESPONSIVE COMPACT LAYOUT BREAKPOINTS --- */
@media(max-width: 768px){
    .container {
        margin: 100px 16px 40px;
        padding: 24px;
        border-radius: 20px;
    }
    .page-title {
        font-size: 26px;
        margin-bottom: 24px;
    }
    .button-group {
        flex-direction: column;
    }
    .image-preview {
        height: 180px;
    }
}
</style>
</head>

<body>

<jsp:include page="admin-header.jsp"/>

<div class="container">

    <h1 class="page-title">Edit Menu Item</h1>

    <div class="image-preview-wrapper">
        <img class="image-preview"
             src="<%= (menu.getMenuImageUrl() == null || menu.getMenuImageUrl().isEmpty())
                      ? request.getContextPath() + "/images/hero-food.jpg"
                      : menu.getMenuImageUrl() %>" 
             alt="Current live catalog item render asset">
        <div class="image-preview-overlay">Live Item Asset Preview</div>
    </div>

    <form action="${pageContext.request.contextPath}/UpdateMenuServlet" method="post">

        <input type="hidden" name="menuId" value="<%= menu.getMenuId() %>">
        <input type="hidden" name="restaurantId" value="<%= menu.getRestaurantId() %>">

        <div class="form-group">
            <label for="item-name">Item Name</label>
            <input type="text" id="item-name" name="itemName" value="<%= menu.getItemName() %>" required>
        </div>

        <div class="form-group">
            <label for="item-desc">Description</label>
            <textarea id="item-desc" rows="4" name="description" placeholder="Provide distinct features, allergens, portion dimensions..."><%= menu.getDescription() %></textarea>
        </div>

        <div class="form-group">
            <label for="item-price">Price (₹)</label>
            <input type="number" id="item-price" step="0.01" name="price" value="<%= menu.getPrice() %>" required>
        </div>

        <div class="form-group">
            <label for="item-cat">Menu Section Category</label>
            <select id="item-cat" name="category">
                <option value="Pizza" <%= menu.getCategory().equalsIgnoreCase("Pizza") ? "selected" : "" %>>Pizza</option>
                <option value="Burger" <%= menu.getCategory().equalsIgnoreCase("Burger") ? "selected" : "" %>>Burger</option>
                <option value="Indian" <%= menu.getCategory().equalsIgnoreCase("Indian") ? "selected" : "" %>>Indian</option>
                <option value="Chinese" <%= menu.getCategory().equalsIgnoreCase("Chinese") ? "selected" : "" %>>Chinese</option>
                <option value="Buckets & Sharing" <%= menu.getCategory().equalsIgnoreCase("Buckets & Sharing") ? "selected" : "" %>>Buckets & Sharing Meals</option>
                <option value="Combos & Value Meals" <%= menu.getCategory().equalsIgnoreCase("Combos & Value Meals") ? "selected" : "" %>>Combos & Value Meals</option>
                <option value="Fried Chicken" <%= menu.getCategory().equalsIgnoreCase("Fried Chicken") ? "selected" : "" %>>Fried Chicken</option>
                <option value="Tenders & Nuggets" <%= menu.getCategory().equalsIgnoreCase("Tenders & Nuggets") ? "selected" : "" %>>Tenders & Nuggets</option>
                <option value="Wings" <%= menu.getCategory().equalsIgnoreCase("Wings") ? "selected" : "" %>>Wings</option>
                <option value="Sandwiches & Wraps" <%= menu.getCategory().equalsIgnoreCase("Sandwiches & Wraps") ? "selected" : "" %>>Sandwiches & Wraps</option>
                <option value="Appetizers & Starters" <%= menu.getCategory().equalsIgnoreCase("Appetizers & Starters") ? "selected" : "" %>>Appetizers & Starters</option>
                <option value="Sides & Snacks" <%= menu.getCategory().equalsIgnoreCase("Sides & Snacks") ? "selected" : "" %>>Sides & Snacks</option>
                <option value="Dips & Sauces" <%= menu.getCategory().equalsIgnoreCase("Dips & Sauces") ? "selected" : "" %>>Dips & Sauces</option>
                <option value="Healthy & Vegan" <%= menu.getCategory().equalsIgnoreCase("Healthy & Vegan") ? "selected" : "" %>>Healthy & Vegan</option>
                <option value="Desserts" <%= menu.getCategory().equalsIgnoreCase("Desserts") ? "selected" : "" %>>Desserts</option>
                <option value="Beverages" <%= menu.getCategory().equalsIgnoreCase("Beverages") ? "selected" : "" %>>Beverages</option>
            </select>
        </div>

        <div class="form-group">
            <label for="item-img">Asset Image URL</label>
            <input type="text" id="item-img" name="menuImageURL" value="<%= menu.getMenuImageUrl() %>" placeholder="https://image-repository-paths.com/photo.jpg">
        </div>

        <div class="checkbox-group">
            <input type="checkbox" id="is-available" name="isAvailable" <%= menu.isAvailable() ? "checked" : "" %>>
            <label for="is-available">Broadcast Item as Available for Realtime Orders</label>
        </div>

        <div class="button-group">
            <button type="submit" class="btn update-btn">
                <svg class="btn-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"></path><polyline points="17 21 17 13 7 13 7 21"></polyline><polyline points="7 3 7 8 15 8"></polyline></svg>
                <span>Update Menu</span>
            </button>

            <a class="btn cancel-btn" href="<%=request.getContextPath()%>/admin/menu?restaurantId=<%=menu.getRestaurantId()%>">
                <span>Cancel</span>
            </a>
        </div>

    </form>

</div>

</body>
</html>