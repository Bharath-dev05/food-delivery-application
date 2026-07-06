<%@ page import="java.util.*" %>
<%@ page import="com.tap.model.Menu" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
List<Menu> menuItems = (List<Menu>) request.getAttribute("menuItems");
%>

<%
String successMessage = (String)session.getAttribute("successMessage");
if(successMessage != null){
    session.removeAttribute("successMessage");
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurant Menu</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <style type="text/css">
    /* Container Workspace setup */
body {
    background: var(--bg);
    color: var(--text);
    padding: 120px 40px 40px;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
}

.container {
    max-width: 1280px;
    margin: 0 auto;
    position: relative;
}

/* Floating Animated Success Toast Alert */
.success-alert {
    background: #1e3a2f;
    color: #22c55e;
    border: 1px solid rgba(34, 197, 94, 0.2);
    padding: 16px 24px;
    border-radius: 12px;
    font-weight: 600;
    margin-bottom: 32px;
    display: flex;
    align-items: center;
    gap: 12px;
    box-shadow: 0 10px 25px rgba(34, 197, 94, 0.05);
    animation: slideDown 0.4s cubic-bezier(0.16, 1, 0.3, 1);
}

.alert-icon {
    width: 20px;
    height: 20px;
    flex-shrink: 0;
}

@keyframes slideDown {
    from { transform: translateY(-20px); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
}

/* Header UI Layout */
.page-header {
    margin-bottom: 48px;
}

.page-title {
    font-size: 42px;
    font-weight: 800;
    letter-spacing: -0.5px;
}

.page-subtitle {
    color: var(--text-muted);
    margin-top: 10px;
    font-size: 16px;
}

/* Strict Grid Structure */
.menu-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
    gap: 32px;
}

/* Premium Card Architecture */
.menu-card {
    background: var(--card);
    border-radius: 24px;
    overflow: hidden;
    border: 1px solid var(--border);
    display: flex;
    flex-direction: column;
    transition: transform 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94), box-shadow 0.3s ease;
}

.menu-card:hover:not(.item-disabled) {
    transform: translateY(-6px);
    box-shadow: 0 12px 30px rgba(0, 0, 0, 0.08);
    background: var(--card-light);
}

/* Dynamic Out of Stock Visual Mask */
.item-disabled {
    opacity: 0.65;
    filter: grayscale(0.2);
}

/* Rigid Proportional Image Containers */
.image-wrapper {
    position: relative;
    width: 100%;
    height: 250px;
    overflow: hidden;
    background: #f3f4f6;
}

.menu-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
    display: block;
    transition: transform 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94);
}

.menu-card:hover:not(.item-disabled) .menu-image {
    transform: scale(1.05);
}

/* Category Badge Positioning */
.category-tag {
    position: absolute;
    top: 16px;
    right: 16px;
    background: rgba(0, 0, 0, 0.6);
    color: #fff;
    backdrop-filter: blur(8px);
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 600;
    letter-spacing: 0.3px;
}

/* Inner Body Content Styling */
.menu-content {
    padding: 24px;
    display: flex;
    flex-direction: column;
    flex-grow: 1;
}

.menu-top {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 16px;
}

.item-name {
    font-size: 20px;
    font-weight: 700;
    line-height: 1.3;
    margin: 0;
}

.price {
    font-size: 20px;
    font-weight: 800;
    color: var(--primary, #22c55e);
    white-space: nowrap;
}

.desc {
    margin: 12px 0 24px;
    color: var(--text-muted);
    font-size: 14px;
    line-height: 1.5;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
}

/* Flexbox Managed Card Footer alignment */
.menu-footer {
    margin-top: auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
}

/* Availability Micro design */
.status-indicator {
    font-size: 13.5px;
    font-weight: 700;
}

.available { color: #22c55e; }
.unavailable { color: #ef4444; }

/* Interactive Add to Cart Action Buttons */
.add-btn {
    background: var(--primary, #22c55e);
    color: white;
    border: none;
    padding: 10px 18px;
    border-radius: 12px;
    font-weight: 700;
    font-size: 14px;
    cursor: pointer;
    display: flex;
    align-items: center;
    gap: 8px;
    transition: all 0.2s ease;
}

.add-btn:hover:not(:disabled) {
    transform: scale(1.03);
    filter: brightness(1.08);
}

.add-btn:disabled {
    background: var(--border);
    color: var(--text-muted);
    cursor: not-allowed;
}

.cart-icon {
    width: 16px;
    height: 16px;
}

/* Empty Fallback Screen Container */
.empty-state {
    text-align: center;
    padding: 80px 20px;
}

.empty-icon {
    font-size: 54px;
    margin-bottom: 16px;
}

/* Responsive Adaptive Adjustments */
@media(max-width: 768px){
    body {
        padding: 90px 20px 20px;
    }

    .page-title {
        font-size: 32px;
    }
    
    .menu-grid {
        grid-template-columns: 1fr;
        gap: 20px;
    }
}
    </style>
</head>
<body>
    <jsp:include page="header.jsp"/>

    <main class="container">
        
        <% if(successMessage != null){ %>
            <div class="success-alert">
                <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"></polyline></svg>
                <span><%= successMessage %></span>
            </div>
        <% } %>

        <header class="page-header">
            <h1 class="page-title">Restaurant Menu</h1>
            <p class="page-subtitle">Choose your favourite dishes and add them to your cart</p>
        </header>

        <% if(menuItems != null && !menuItems.isEmpty()){ %>
            
            <div class="menu-grid">
            <% for(Menu m : menuItems){ %>

                <article class="menu-card <%= !m.isAvailable() ? "item-disabled" : "" %>">
                    
                    <div class="image-wrapper">
                        <img class="menu-image"
                             src="<%= (m.getMenuImageUrl()==null || m.getMenuImageUrl().isEmpty())
                                     ? pageContext.getRequest().getServletContext().getContextPath()+"/images/hero-food.jpg"
                                     : m.getMenuImageUrl() %>"
                             alt="<%=m.getItemName()%>"
                             loading="lazy">
                        
                        <span class="category-tag"><%=m.getCategory()%></span>
                    </div>

                    <div class="menu-content">
                        <div class="menu-top">
                            <h2 class="item-name"><%=m.getItemName()%></h2>
                            <div class="price">₹<%=m.getPrice()%></div>
                        </div>

                        <p class="desc"><%=m.getDescription()%></p>

                        <div class="menu-footer">
                            <div class="availability">
                                <% if(m.isAvailable()){ %>
                                    <span class="status-indicator available">● Available</span>
                                <% } else { %>
                                    <span class="status-indicator unavailable">● Out of Stock</span>
                                <% } %>
                            </div>

                            <form action="<%=request.getContextPath()%>/CartServlet" method="post">
                                <input type="hidden" name="menuId" value="<%=m.getMenuId()%>">
                                <input type="hidden" name="restaurantId" value="<%=m.getRestaurantId()%>">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="quantity" value="1">
                                
                                <button class="add-btn" type="submit" <%= !m.isAvailable() ? "disabled" : "" %>>
                                    <svg class="cart-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="9" cy="21" r="1"></circle><circle cx="20" cy="21" r="1"></circle><path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path></svg>
                                    <span>Add To Cart</span>
                                </button>
                            </form>
                        </div>
                    </div>
                </article>

            <% } %>
            </div>

        <% } else { %>
            
            <div class="empty-state">
                <div class="empty-icon">🍽️</div>
                <h2>No Menu Available</h2>
                <p>This restaurant hasn't added any dishes yet. Check back soon!</p>
            </div>
            
        <% } %>
    </main>

    <jsp:include page="footer.jsp"/>
</body>
</html>