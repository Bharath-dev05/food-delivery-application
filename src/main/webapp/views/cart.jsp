<%@ page import="java.util.*" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
Cart cart = (Cart) session.getAttribute("cart");
Map<Integer, CartItem> cartItems = null;
int currentRestaurantId = 0;

if (cart != null) {
    cartItems = cart.getItems(); 
    if (cartItems != null && !cartItems.isEmpty()) {
        currentRestaurantId = cartItems.values().iterator().next().getRestaurantId();
    }
}
double grandTotal = 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Cart</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    
    <style type="text/css">
    /* Container framework configurations */
body {
    background: var(--bg);
    color: var(--text);
    padding: 120px 40px 40px;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
}

.container {
    max-width: 1280px;
    margin: 0 auto;
}

/* Header layout setups */
.cart-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    margin-bottom: 40px;
    flex-wrap: wrap;
}

.page-title {
    font-size: 36px;
    font-weight: 800;
    letter-spacing: -0.5px;
}

.badge-count {
    display: inline-block;
    color: var(--text-muted);
    font-size: 15px;
    margin-top: 4px;
}

/* Inline action buttons */
.add-more-btn {
    display: flex;
    align-items: center;
    gap: 8px;
    background: transparent;
    color: var(--primary, #22c55e);
    border: 1.5px solid var(--primary, #22c55e);
    padding: 10px 18px;
    border-radius: 12px;
    text-decoration: none;
    font-weight: 700;
    font-size: 14px;
    transition: all 0.2s ease;
}

.add-more-btn:hover {
    background: rgba(34, 197, 94, 0.08);
}

/* Global Icon setups */
.icon {
    width: 16px;
    height: 16px;
}

/* Two-column responsive architecture layout */
.cart-layout {
    display: grid;
    grid-template-columns: 1fr 380px;
    gap: 40px;
    align-items: flex-start;
}

.cart-items-list {
    display: flex;
    flex-direction: column;
    gap: 20px;
}

/* Core item card configurations */
.cart-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 20px;
    padding: 20px;
    display: flex;
    align-items: center;
    gap: 24px;
    transition: box-shadow 0.2s ease;
}

.cart-card:hover {
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.04);
}

/* Secure cropped image frame constraints */
.cart-card .image-wrapper {
    width: 90px;
    height: 90px;
    border-radius: 14px;
    overflow: hidden;
    flex-shrink: 0;
    background: #f3f4f6;
}

.food-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
}

/* Meta texts column spacing */
.cart-info {
    flex-grow: 1;
}

.item-name {
    font-size: 18px;
    font-weight: 700;
    margin-bottom: 6px;
}

.pricing-meta {
    display: flex;
    gap: 16px;
    font-size: 14px;
}

.unit-price {
    color: var(--text-muted);
}

.subtotal-price {
    color: var(--text);
    font-weight: 700;
}

/* Dynamic forms buttons layout handles */
.cart-actions {
    display: flex;
    align-items: center;
    gap: 24px;
}

.inline-form {
    display: inline-flex;
}

/* Inline operational counters */
.qty-box {
    display: flex;
    align-items: center;
    background: var(--card-light, #f9fafb);
    border: 1px solid var(--border);
    border-radius: 10px;
    padding: 4px;
}

.qty-btn {
    background: transparent;
    border: none;
    color: var(--text);
    width: 32px;
    height: 32px;
    font-size: 18px;
    font-weight: 600;
    cursor: pointer;
    border-radius: 8px;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: background 0.2s ease;
}

.qty-btn:hover {
    background: var(--border);
}

.qty-count {
    font-size: 15px;
    font-weight: 700;
    min-width: 24px;
    text-align: center;
}

/* Item deletion buttons configuration */
.remove-btn {
    background: transparent;
    border: none;
    color: #ef4444;
    cursor: pointer;
    font-weight: 600;
    font-size: 14px;
    display: flex;
    align-items: center;
    gap: 6px;
    padding: 8px;
    border-radius: 8px;
    transition: background 0.2s ease;
}

.remove-btn:hover {
    background: rgba(239, 68, 68, 0.08);
}

/* Summary aggregated aside cards styling panel */
.summary-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    padding: 30px;
    position: sticky;
    top: 140px; /* Accounts for fixed sticky navigation headers overhead */
}

.summary-title {
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 24px;
}

.summary-rows {
    display: flex;
    flex-direction: column;
    gap: 14px;
}

.summary-row {
    display: flex;
    justify-content: space-between;
    font-size: 15px;
}

.summary-row .label {
    color: var(--text-muted);
}

.summary-row .value {
    font-weight: 600;
}

.price-green {
    color: #22c55e;
}

.summary-divider {
    border: none;
    border-top: 1px dashed var(--border);
    margin: 20px 0;
}

.summary-total {
    display: flex;
    justify-content: space-between;
    font-size: 18px;
    font-weight: 800;
    margin-bottom: 24px;
}

/* Master Checkout Action Handles */
.checkout-btn {
    width: 100%;
    background: var(--primary, #22c55e);
    color: white;
    border: none;
    padding: 14px;
    border-radius: 14px;
    font-size: 16px;
    font-weight: 700;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    transition: all 0.2s ease;
}

.checkout-btn:hover {
    filter: brightness(1.06);
    transform: scale(1.01);
}

/* Fallback state empty views styling context */
.empty-cart {
    text-align: center;
    padding: 80px 20px;
    max-width: 480px;
    margin: 0 auto;
}

.empty-icon {
    font-size: 64px;
    margin-bottom: 20px;
}

.empty-text {
    color: var(--text-muted);
    margin: 10px 0 30px;
    line-height: 1.5;
}

.explore-btn {
    display: inline-block;
    background: var(--primary, #22c55e);
    color: white;
    text-decoration: none;
    padding: 12px 28px;
    border-radius: 12px;
    font-weight: 700;
    transition: background 0.2s ease;
}

/* Adaptive mobile layout adjustments */
@media (max-width: 992px) {
    .cart-layout {
        grid-template-columns: 1fr;
        gap: 32px;
    }
    
    .summary-card {
        position: static;
    }
}

@media (max-width: 576px) {
    body {
        padding: 90px 16px 16px;
    }
    
    .cart-card {
        flex-direction: column;
        align-items: flex-start;
        gap: 16px;
    }
    
    .cart-card .image-wrapper {
        width: 100%;
        height: 140px;
    }
    
    .cart-actions {
        width: 100%;
        justify-content: space-between;
    }
}
    </style>
</head>
<body>

<jsp:include page="header.jsp"/>

<main class="container">
<div class="cart-wrapper">

    <header class="cart-header">
        <div class="header-left">
            <h1 class="page-title">Shopping Cart</h1>
            <% if(cartItems != null && !cartItems.isEmpty()) { %>
                <span class="badge-count"><%= cartItems.size() %> items selected</span>
            <% } %>
        </div>
        
        <% if(cartItems != null && !cartItems.isEmpty()) { %>
            <a href="${pageContext.request.contextPath}/menu?restaurantId=<%= currentRestaurantId %>" class="add-more-btn">
                <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                <span>Add More Items</span>
            </a>
        <% } %>
    </header>

    <% if(cartItems != null && !cartItems.isEmpty()) { %>
        
        <div class="cart-layout">
            
            <section class="cart-items-list">
                <% 
                for(CartItem item : cartItems.values()){ 
                    grandTotal += item.getTotalPrice();
                %>
                    <article class="cart-card">
                        <div class="image-wrapper">
                            <img class="food-image" src="<%= item.getMenuImageUrl() %>" alt="<%= item.getName() %>" loading="lazy">
                        </div>
                        
                        <div class="cart-info">
                            <h2 class="item-name"><%= item.getName() %></h2>
                            <div class="pricing-meta">
                                <span class="unit-price">₹<%= String.format("%.2f", item.getPrice()) %> each</span>
                                <span class="subtotal-price">₹<%= String.format("%.2f", item.getTotalPrice()) %></span>
                            </div>
                        </div>

                        <div class="cart-actions">
                            <div class="qty-box">
                                <form method="post" action="<%=request.getContextPath()%>/CartServlet" class="inline-form">
                                    <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
                                    <input type="hidden" name="restaurantId" value="<%=item.getRestaurantId()%>">
                                    
                                    <% if(item.getQuantity() - 1 <= 0) { %>
                                        <input type="hidden" name="action" value="delete">
                                    <% } else { %>
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>"> 
                                    <% } %>
                                    <button type="submit" class="qty-btn" aria-label="Decrease quantity">−</button>
                                </form>

                                <span class="qty-count"><%= item.getQuantity() %></span>
                                
                                <form method="post" action="<%=request.getContextPath()%>/CartServlet" class="inline-form">
                                    <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
                                    <input type="hidden" name="restaurantId" value="<%=item.getRestaurantId()%>">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>"> 
                                    <button type="submit" class="qty-btn" aria-label="Increase quantity">+</button>
                                </form>
                            </div>
                            
                            <form method="post" action="<%=request.getContextPath()%>/CartServlet" class="inline-form">
                                <input type="hidden" name="menuId" value="<%=item.getMenuId()%>">
                                <input type="hidden" name="restaurantId" value="<%=item.getRestaurantId()%>">
                                <input type="hidden" name="action" value="delete">
                                <button type="submit" class="remove-btn">
                                    <svg class="icon trash-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg>
                                    <span>Remove</span>
                                </button>
                            </form>
                        </div>
                    </article>
                <% } %>
            </section>

            <aside class="summary-card">
                <h2 class="summary-title">Bill Details</h2>

                <div class="summary-rows">
                    <div class="summary-row">
                        <span class="label">Item Total</span>
                        <span class="value">₹<%= String.format("%.2f", grandTotal) %></span>
                    </div>

                    <div class="summary-row">
                        <span class="label">Delivery Fee</span>
                        <span class="value price-green">₹40.00</span>
                    </div>

                    <div class="summary-row">
                        <span class="label">Taxes & Charges</span>
                        <span class="value">₹20.00</span>
                    </div>
                </div>

                <hr class="summary-divider">

                <div class="summary-total">
                    <span>Grand Total</span>
                    <span>₹<%= String.format("%.2f", grandTotal + 60) %></span>
                </div>

                <form action="<%=request.getContextPath()%>/views/checkout.jsp" method="get">
                    <button class="checkout-btn">
                        <span>Proceed To Checkout</span>
                        <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                    </button>
                </form>
            </aside>

        </div>

    <% } else { %>

        <div class="empty-cart">
            <div class="empty-icon">🛒</div>
            <h2>Your Cart Is Empty</h2>
            <p class="empty-text">Good food is always cooking! Add items from your favourite restaurant to get started.</p>
            <a href="${pageContext.request.contextPath}/restaurants" class="explore-btn">
               Explore Restaurants
            </a>
        </div>

    <% } %>

</div>
</main>

<jsp:include page="footer.jsp"/>

</body>
</html>