<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Restaurant"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Discover Restaurants</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/restaurants.css">
    <style type="text/css">
    /* Container Frame adjustments */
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

/* Modern Layout Header with Filters */
.page-header {
    display: flex;
    flex-direction: column;
    gap: 24px;
    margin-bottom: 48px;
}

.page-title {
    font-size: 42px;
    font-weight: 800;
    letter-spacing: -0.5px;
}

.page-subtitle {
    color: var(--text-muted);
    margin-top: 8px;
    font-size: 16px;
}

/* Controls Alignment Block */
.page-controls {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 16px;
    flex-wrap: wrap;
}

.search-wrapper {
    position: relative;
    flex: 1;
    max-width: 400px;
}

.search-input {
    width: 100%;
    padding: 12px 16px 12px 48px;
    border-radius: 12px;
    border: 1px solid var(--border);
    background: var(--card);
    color: var(--text);
    font-size: 15px;
    transition: all 0.3s ease;
}

.search-input:focus {
    outline: none;
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.15);
}

.search-icon {
    position: absolute;
    left: 16px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--text-muted);
    width: 18px;
    height: 18px;
}

.filter-group {
    display: flex;
    gap: 10px;
}

.filter-btn {
    background: var(--card);
    border: 1px solid var(--border);
    color: var(--text);
    padding: 10px 18px;
    border-radius: 20px;
    font-weight: 600;
    font-size: 14px;
    cursor: pointer;
    transition: all 0.2s ease;
}

.filter-btn:hover {
    background: var(--card-light);
    border-color: var(--text-muted);
}

.filter-btn.active {
    background: var(--primary, #22c55e);
    color: #fff;
    border-color: var(--primary, #22c55e);
}

/* Grid Framework Optimization */
.restaurant-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(310px, 1fr));
    gap: 30px;
}

/* Premium Component Card Upgrade */
.restaurant-card {
    background: var(--card);
    border-radius: 24px;
    overflow: hidden;
    transition: transform 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94), box-shadow 0.3s ease;
    border: 1px solid var(--border);
    position: relative;
}

.restaurant-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 12px 30px rgba(0, 0, 0, 0.08);
    background: var(--card-light);
}

.restaurant-link {
    text-decoration: none;
    color: inherit;
    display: block;
}


/* 1. Explicitly isolate the image frame container */
.image-wrapper {
    position: relative;
    width: 100%;
    height: 260px;         /* Sets a crisp, fixed height for consistency */
    overflow: hidden;      /* Clips any edge overflowing during zoom animations */
    background: #f3f4f6;   /* Fallback skeleton color while image loads */
}

/* 2. Constrain and preserve original photo proportions */
.restaurant-image {
    width: 100%;
    height: 100%;
    object-fit: cover;     /* Crucial: Scales and crops cleanly without stretching */
    object-position: center; /* Ensures the focus remains right in the middle */
    display: block;        /* Removes inline microscopic whitespace gaps underneath */
    transition: transform 0.5s cubic-bezier(0.25, 0.46, 0.45, 0.94);
}

/* 3. Smooth macro interaction effect on hover */
.restaurant-card:hover .restaurant-image {
    transform: scale(1.06); /* Clean, controlled cinematic preview zoom */
}



/* Dynamic Overlaid Badge */
.badge-featured {
    position: absolute;
    top: 16px;
    left: 16px;
    background: rgba(239, 68, 68, 0.9);
    color: white;
    padding: 6px 12px;
    font-size: 12px;
    font-weight: 700;
    border-radius: 30px;
    text-transform: uppercase;
    backdrop-filter: blur(4px);
}

/* Inner Layout Card Content */
.restaurant-body {
    padding: 24px;
}

.restaurant-top {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 12px;
}

.restaurant-name {
    font-size: 20px;
    font-weight: 700;
    line-height: 1.3;
    margin: 0;
}

/* Clean UI Badging for Reviews */
.rating {
    background: rgba(34, 197, 94, 0.1);
    color: #22c55e;
    padding: 6px 10px;
    border-radius: 10px;
    font-size: 14px;
    font-weight: 700;
    display: flex;
    align-items: center;
    gap: 4px;
    flex-shrink: 0;
}

.star-icon {
    width: 14px;
    height: 14px;
}

/* Subtitle Cuisines */
.cuisine {
    margin-top: 10px;
}

.cuisine-tag {
    display: inline-block;
    font-size: 14px;
    color: var(--text-muted);
}

/* Vector SVGs Layout setup */
.icon {
    width: 16px;
    height: 16px;
    vertical-align: middle;
}

.restaurant-meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 20px;
}

.delivery-time {
    color: var(--text);
    font-weight: 600;
    font-size: 14px;
    display: flex;
    align-items: center;
    gap: 6px;
}

.delivery-time .clock-icon {
    color: var(--primary);
}

.status-indicator {
    font-size: 14px;
    font-weight: 700;
}

.open { color: #22c55e; }
.closed { color: #ef4444; }

/* Structural Bottom Borders */
.restaurant-footer {
    margin-top: 20px;
    padding-top: 16px;
    border-top: 1px solid var(--border);
}

.address {
    color: var(--text-muted);
    font-size: 13.5px;
    line-height: 1.4;
    display: flex;
    align-items: flex-start;
    gap: 6px;
}

.address .pin-icon {
    margin-top: 2px;
    flex-shrink: 0;
}

/* Zero Data Component View */
.empty-state {
    grid-column: 1 / -1;
    text-align: center;
    padding: 60px 20px;
}

.empty-icon {
    font-size: 48px;
    margin-bottom: 16px;
}

/* Responsive Adaptive Controls */
@media(max-width: 768px){
    body {
        padding: 90px 20px 20px;
    }

    .page-title {
        font-size: 32px;
    }

    .page-controls {
        flex-direction: column;
        align-items: stretch;
    }

    .search-wrapper {
        max-width: 100%;
    }
    
    .filter-group {
        overflow-x: auto;
        padding-bottom: 4px;
    }
}
    </style>
</head>
<body>
    <jsp:include page="/views/header.jsp" />

    <main class="container">
        <header class="page-header">
            <div class="header-text">
                <h1 class="page-title">Discover Restaurants</h1>
                <p class="page-subtitle">Find your favourite food and order instantly</p>
            </div>
            
            <div class="page-controls">
                <div class="search-wrapper">
                    <svg class="icon search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                    <input type="text" placeholder="Search restaurants or cuisines..." class="search-input">
                </div>
                <div class="filter-group">
                    <button class="filter-btn active">All</button>
                    <button class="filter-btn">Top Rated</button>
                    <button class="filter-btn">Fast Delivery</button>
                </div>
            </div>
        </header>

        <div class="restaurant-grid">
        <%
        List<Restaurant> restaurants = (List<Restaurant>)request.getAttribute("restaurants");

        if(restaurants != null && !restaurants.isEmpty()) {
            for(Restaurant r : restaurants) {
        %>

            <article class="restaurant-card">
                <a class="restaurant-link" href="${pageContext.request.contextPath}/menu?restaurantId=<%=r.getRestaurantId()%>">
                    
                    <div class="image-wrapper">
                        <img class="restaurant-image" 
                             src="<%= (r.getRestaurantImageURL()==null || r.getRestaurantImageURL().isEmpty()) 
                                     ? pageContext.getRequest().getServletContext().getContextPath()+"/images/hero-food.jpg" 
                                     : r.getRestaurantImageURL() %>" 
                             alt="<%=r.getName()%>"
                             loading="lazy">
                        
                        <% if(r.getRating() >= 4.5) { %>
                            <span class="badge-featured">Trending</span>
                        <% } %>
                    </div>

                    <div class="restaurant-body">
                        <div class="restaurant-top">
                            <h2 class="restaurant-name"><%=r.getName()%></h2>
                            <div class="rating">
                                <svg class="icon star-icon" viewBox="0 0 24 24" fill="currentColor"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                                <span><%=r.getRating()%></span>
                            </div>
                        </div>

                        <div class="cuisine">
                            <span class="cuisine-tag"><%=r.getCuisineType()%></span>
                        </div>

                        <div class="restaurant-meta">
                            <div class="delivery-time">
                                <svg class="icon clock-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="1" y="3" width="15" height="13"></rect><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon><circle cx="5.5" cy="18.5" r="2.5"></circle><circle cx="18.5" cy="18.5" r="2.5"></circle></svg>
                                <time><%=r.getDeliveryTime()%> mins</time>
                            </div>

                            <div class="status">
                                <% if(r.isActive()){ %>
                                    <span class="status-indicator open">● Open Now</span>
                                <% } else { %>
                                    <span class="status-indicator closed">● Closed</span>
                                <% } %>
                            </div>
                        </div>

                        <div class="restaurant-footer">
                            <div class="address">
                                <svg class="icon pin-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                                <span><%=r.getAddress()%></span>
                            </div>
                        </div>
                    </div>
                </a>
            </article>

        <% 
            } 
        } else { 
        %>
            <div class="empty-state">
                <div class="empty-icon">🍽️</div>
                <h3>No Restaurants Found</h3>
                <p>We couldn't find any active kitchens near you right now.</p>
            </div>
        <% } %>
        </div>
    </main>

    <jsp:include page="footer.jsp"/>
</body>
</html>