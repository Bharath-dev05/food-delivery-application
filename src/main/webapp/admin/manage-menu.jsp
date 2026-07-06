<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Menu"%>

<%
List<Menu> menuItems = (List<Menu>)request.getAttribute("menuItems");
int restaurantId = (Integer)request.getAttribute("restaurantId");
request.setAttribute("restaurantId", restaurantId);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Restaurant Menu | Admin Dashboard</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">

<style>
/* --- 1. CORE CANVAS ARCHITECTURE --- */
body {
    background: var(--bg);
    color: var(--text, #ffffff);
    font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    margin: 0;
    padding: 0;
}

.container {
    max-width: 1280px;
    margin: 0 auto;
    padding: 120px 40px 60px; /* Pads perfectly beneath the top admin-header */
    box-sizing: border-box;
}

/* --- 2. HEADER STRIP ALIGNMENTS --- */
.header-action-strip {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 35px;
    gap: 20px;
}

.header-action-strip h1 {
    font-size: 36px;
    font-weight: 800;
    letter-spacing: -0.5px;
    margin: 0;
}

/* --- 3. DYNAMIC MENU CARDS MATRIX --- */
.menu-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(310px, 1fr));
    gap: 28px;
    margin-bottom: 40px;
}

.menu-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    overflow: hidden;
    display: flex;
    flex-direction: column;
    transition: transform 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94), background-color 0.2s;
}

.menu-card:hover {
    transform: translateY(-4px);
    background: var(--card-light);
}

.image-frame {
    position: relative;
    width: 100%;
    height: 200px;
    background: rgba(0, 0, 0, 0.2);
    overflow: hidden;
}

.menu-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

/* Subtle overlay category capsule */
.category-pill {
    position: absolute;
    top: 16px;
    left: 16px;
    background: rgba(15, 23, 42, 0.75);
    backdrop-filter: blur(8px);
    border: 1px solid rgba(255, 255, 255, 0.1);
    color: var(--text);
    padding: 6px 14px;
    border-radius: 30px;
    font-size: 11.5px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.menu-content {
    padding: 24px;
    display: flex;
    flex-direction: column;
    flex-grow: 1;
}

.item-name {
    font-size: 20px;
    font-weight: 700;
    margin: 0 0 10px 0;
    line-height: 1.3;
    letter-spacing: -0.2px;
}

.description {
    color: var(--text-muted);
    font-size: 14px;
    line-height: 1.5;
    margin-bottom: 20px;
    display: -webkit-box;
    -webkit-line-clamp: 3;
    -webkit-box-orient: vertical;
    overflow: hidden;
    text-overflow: ellipsis;
    flex-grow: 1;
}

.price-tag {
    color: var(--primary);
    font-size: 24px;
    font-weight: 800;
    margin-bottom: 20px;
    letter-spacing: -0.5px;
}

/* --- 4. ACTION SUB-BUTTON LAYOUT --- */
.card-actions-row {
    display: flex;
    gap: 12px;
}

.action-link {
    flex: 1;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 6px;
    padding: 11px;
    border-radius: 12px;
    font-size: 13.5px;
    font-weight: 700;
    text-decoration: none;
    transition: all 0.2s ease;
}

.edit-action {
    background: rgba(59, 130, 246, 0.1);
    color: #3b82f6;
    border: 1px solid rgba(59, 130, 246, 0.15);
}

.edit-action:hover {
    background: #3b82f6;
    color: #ffffff;
}

.delete-action {
    background: rgba(239, 68, 68, 0.08);
    color: #ef4444;
    border: 1px solid rgba(239, 68, 68, 0.15);
}

.delete-action:hover {
    background: #ef4444;
    color: #ffffff;
}

/* Common UI Buttons Global Anchor Tokens */
.add-btn {
    text-decoration: none;
    background: var(--primary);
    color: #ffffff;
    padding: 12px 22px;
    border-radius: 14px;
    font-size: 14.5px;
    font-weight: 700;
    display: inline-flex;
    align-items: center;
    gap: 8px;
    transition: all 0.2s ease;
}

.add-btn:hover {
    filter: brightness(1.1);
    transform: translateY(-1px);
}

.back-strip-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    text-decoration: none;
    background: rgba(255, 255, 255, 0.04);
    color: var(--text-muted);
    padding: 12px 20px;
    border-radius: 12px;
    font-size: 14px;
    font-weight: 700;
    border: 1px solid var(--border);
    transition: all 0.2s ease;
}

.back-strip-btn:hover {
    background: rgba(255, 255, 255, 0.08);
    color: var(--text);
    transform: translateX(-2px);
}

.svg-vector-icon {
    width: 16px;
    height: 16px;
    color: inherit;
    stroke-width: 2.5;
    fill: none;
    stroke: currentColor;
}

/* --- 5. EMPTY CATALOG FALLBACK PLATFORMS --- */
.empty-catalog-box {
    background: var(--card);
    border: 1px solid var(--border);
    padding: 60px 24px;
    border-radius: 24px;
    text-align: center;
    margin-bottom: 40px;
}

.empty-catalog-box h2 {
    font-size: 22px;
    font-weight: 800;
    margin: 0 0 8px 0;
}

.empty-catalog-box p {
    color: var(--text-muted);
    font-size: 14.5px;
    margin: 0 0 24px 0;
}

/* --- 6. MOBILE SMARTPHONE ADAPTIVITY INTERFACES --- */
@media(max-width: 768px){
    .container { padding: 100px 20px 40px; }
    .header-action-strip { flex-direction: column; align-items: flex-start; gap: 14px; }
    .header-action-strip h1 { font-size: 28px; }
    .menu-grid { grid-template-columns: 1fr; gap: 20px; }
}
</style>
</head>

<body>

<jsp:include page="admin-header.jsp"/>

<main class="container">

    <header class="header-action-strip">
        <h1>Restaurant Menu</h1>
        
        <a class="add-btn" href="${pageContext.request.contextPath}/admin/add-menu.jsp?restaurantId=<%= restaurantId %>">
            <svg class="svg-vector-icon" viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
            <span>Add Item</span>
        </a>
    </header>

    <%
    if(menuItems != null && !menuItems.isEmpty()){
    %>
        <div class="menu-grid">
        <%
        for(Menu menu : menuItems){
        %>
            <article class="menu-card">
                
                <div class="image-frame">
                    <img class="menu-image" 
                         src="<%= (menu.getMenuImageUrl() == null || menu.getMenuImageUrl().isEmpty())
                                  ? request.getContextPath() + "/images/hero-food.jpg"
                                  : menu.getMenuImageUrl() %>" 
                         alt="<%= menu.getItemName() %> display file asset">
                    <span class="category-pill"><%= menu.getCategory() %></span>
                </div>

                <div class="menu-content">
                    <h2 class="item-name"><%= menu.getItemName() %></h2>
                    <p class="description"><%= menu.getDescription() %></p>
                    <div class="price-tag">₹<%= String.format("%.2f", menu.getPrice()) %></div>

                    <div class="card-actions-row">
                        <a href="${pageContext.request.contextPath}/EditMenuServlet?menuId=<%=menu.getMenuId()%>" class="action-link edit-action">
                            <svg class="svg-vector-icon" viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 1 1 3 3L12 15l-4 1 1-4Z"></path></svg>
                            <span>Edit</span>
                        </a>

                        <a href="${pageContext.request.contextPath}/DeleteMenuServlet?menuId=<%=menu.getMenuId()%>&restaurantId=<%=menu.getRestaurantId()%>" 
                           class="action-link delete-action" 
                           onclick="return confirm('Are you sure you want to delete this menu item from active inventories?')">
                            <svg class="svg-vector-icon" viewBox="0 0 24 24"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                            <span>Delete</span>
                        </a>
                    </div>
                </div>

            </article>
        <%
        }
        %>
        </div>
    <%
    } else {
    %>
        <div class="empty-catalog-box">
            <h2>No Menu Items Found</h2>
            <p>This restaurant's catalog index is empty. Begin loading food entries right away.</p>
            <a class="add-btn" style="display: inline-flex;" href="${pageContext.request.contextPath}/admin/add-menu.jsp?restaurantId=<%= restaurantId %>">
                <svg class="svg-vector-icon" viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                <span>Add First Menu Item</span>
            </a>
        </div>
    <%
    }
    %>

    <a class="back-strip-btn" href="${pageContext.request.contextPath}/admin/restaurants">
        <svg class="svg-vector-icon" viewBox="0 0 24 24"><line x1="19" y1="12" x2="5" y2="12"></line><polyline points="12 19 5 12 12 5"></polyline></svg>
        <span>Back to Restaurants</span>
    </a>

</main>

</body>
</html>