<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Order"%>
<%@ page import="com.tap.model.OrderItem"%>
<%@ page import="com.tap.model.User"%>
<%@ page import="com.tap.model.Restaurant"%>
<%@ page import="com.tap.DAOImpl.MenuDAOImpl"%>
<%@ page import="com.tap.model.Menu"%>

<%
Order order = (Order)request.getAttribute("order");
User customer = (User)request.getAttribute("customer");
Restaurant restaurant = (Restaurant)request.getAttribute("restaurant");
List<OrderItem> items = (List<OrderItem>)request.getAttribute("items");

MenuDAOImpl menuDAO = new MenuDAOImpl();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Delivery Order Details</title>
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
    color: white;
    padding-top: 80px; /* Offset fixed header space */
}

.container {
    width: 90%;
    max-width: 1200px;
    margin: 40px auto;
    animation: fadeIn 0.4s ease-out;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
}

/* Back Button Component Navigation */
.back-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    text-decoration: none;
    color: var(--text-muted);
    background: var(--card);
    border: 1px solid var(--border);
    padding: 10px 18px;
    border-radius: 10px;
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 25px;
    transition: all 0.2s ease;
}

.back-btn:hover {
    color: white;
    border-color: rgba(255,255,255,0.2);
    background: var(--card-light);
}

/* Summary Header Blocks Layout */
.order-header-block {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    margin-bottom: 35px;
}

.page-title {
    font-size: 36px;
    font-weight: 800;
    letter-spacing: -0.5px;
    margin: 0;
}

.status-badge {
    display: inline-block;
    padding: 6px 16px;
    border-radius: 30px;
    background: rgba(34, 197, 94, 0.1);
    border: 1px solid rgba(34, 197, 94, 0.2);
    color: #22c55e;
    font-size: 13px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

/* Functional Dashboard Grid Formats */
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
    gap: 20px;
    margin-bottom: 25px;
}

.card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 18px;
    padding: 24px;
    transition: border-color 0.2s;
}

.card:hover {
    border-color: rgba(255, 255, 255, 0.08);
}

.card h2 {
    color: white;
    font-size: 18px;
    font-weight: 700;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 8px;
}

.card h2::after {
    content: '';
    flex: 1;
    height: 1px;
    background: var(--border);
}

.info-row {
    margin-bottom: 14px;
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.info-row:last-child {
    margin-bottom: 0;
}

.info-row label {
    font-size: 11px;
    text-transform: uppercase;
    color: var(--text-muted);
    font-weight: 700;
    letter-spacing: 0.5px;
}

.info-row span {
    font-size: 15px;
    color: white;
    line-height: 1.5;
}

/* Itemized Order Table Element Redesign */
.items-card {
    margin-top: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 10px;
}

table th {
    background: var(--card-light);
    color: var(--text-muted);
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    padding: 14px 16px;
    text-align: left;
    border-radius: 8px;
}

table td {
    padding: 16px;
    font-size: 15px;
    border-bottom: 1px solid var(--border);
    color: white;
}

table tr:last-child td {
    border-bottom: none;
}

.total-strip {
    margin-top: 24px;
    padding-top: 20px;
    border-top: 1px solid var(--border);
    display: flex;
    justify-content: flex-end;
    align-items: center;
    gap: 12px;
}

.total-strip label {
    font-size: 14px;
    color: var(--text-muted);
    font-weight: 600;
}

.total-strip value {
    font-size: 26px;
    color: var(--primary);
    font-weight: 800;
    letter-spacing: -0.5px;
}

/* Bottom Actions Control Strip */
.actions-pouch {
    margin-top: 40px;
    padding: 24px;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 18px;
    display: flex;
    justify-content: center;
    align-items: center;
}

.action-btn {
    background: var(--primary);
    color: black;
    border: none;
    padding: 16px 40px;
    border-radius: 12px;
    cursor: pointer;
    font-size: 15px;
    font-weight: 700;
    transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
    width: 100%;
    max-width: 320px;
}

.action-btn:hover {
    opacity: 0.9;
    transform: translateY(-1px);
}

.action-btn:active {
    transform: translateY(0);
}

.completed-banner {
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 16px;
    color: #22c55e;
    font-weight: 700;
    background: rgba(34, 197, 94, 0.05);
    border: 1px dashed rgba(34, 197, 94, 0.2);
    padding: 14px 28px;
    border-radius: 12px;
}

/* Mobile Breakpoint Media Controls */
@media(max-width: 768px) {
    .order-header-block {
        flex-direction: column;
        align-items: flex-start;
        gap: 12px;
    }
    .page-title {
        font-size: 30px;
    }
    table th:nth-child(2), table td:nth-child(2) {
        text-align: center;
    }
    .action-btn {
        max-width: 100%;
    }
}
</style>
</head>

<body>

<jsp:include page="delivery-header.jsp"/>

<div class="container">

    <!-- Screen Navigation Header -->
    <a class="back-btn" href="<%=request.getContextPath()%>/delivery/dashboard">
        <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
            <path stroke-linecap="round" stroke-linejoin="round" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
        </svg>
        <span>Back to Dashboard</span>
    </a>

    <!-- Order Summary Tracker Header -->
    <header class="order-header-block">
        <h1 class="page-title">Order #<%=order.getOrderId()%></h1>
        <span class="status-badge"><%=order.getStatus()%></span>
    </header>

    <!-- Operational Locations Metadata Grid Section -->
    <section class="grid">
        <div class="card">
            <h2>Restaurant</h2>
            <div class="info-row">
                <label>Name</label>
                <span><%=restaurant.getName()%></span>
            </div>
            <div class="info-row">
                <label>Address</label>
                <span><%=restaurant.getAddress()%></span>
            </div>
            <div class="info-row">
                <label>Target Delivery Frame</label>
                <span><%=restaurant.getDeliveryTime()%> mins</span>
            </div>
        </div>

        <div class="card">
            <h2>Customer</h2>
            <div class="info-row">
                <label>Name</label>
                <span><%=customer.getUserName()%></span>
            </div>
            <div class="info-row">
                <label>Email ID</label>
                <span><%=customer.getEmail()%></span>
            </div>
            <div class="info-row">
                <label>Dropoff Location Address</label>
                <span><%=customer.getAddress()%></span>
            </div>
        </div>
    </section>

    <!-- Itemized Breakdown Listing Receipt Table Sheet -->
    <section class="card items-card">
        <h2>Ordered Items</h2>
        <table>
            <thead>
                <tr>
                    <th>Item Description</th>
                    <th>Quantity</th>
                    <th style="text-align: right;">Subtotal</th>
                </tr>
            </thead>
            <tbody>
            <%
            for(OrderItem item : items){
                Menu menu = menuDAO.getMenu(item.getMenuId());
            %>
                <tr>
                    <td><%=menu.getItemName()%></td>
                    <td><%=item.getQuantity()%></td>
                    <td style="text-align: right; font-weight: 600;">₹<%=item.getItemTotal()%></td>
                </tr>
            <%
            }
            %>
            </tbody>
        </table>

        <div class="total-strip">
            <label>Grand Total</label>
            <value>₹<%=order.getTotalAmount()%></value>
        </div>
    </section>

    <!-- Financial Accounting Context Metadata Panel Block -->
    <section class="grid" style="margin-top: 20px;">
        <div class="card">
            <h2>Payment Ledger</h2>
            <div class="info-row">
                <label>Payment Method</label>
                <span><%=order.getPaymentMethod()%></span>
            </div>
            <div class="info-row">
                <label>Placement Timestamp Date</label>
                <span><%=order.getOrderDate()%></span>
            </div>
        </div>
    </section>

    <!-- Driver Execution Status Actions Pouch Terminal Block -->
    <footer class="actions-pouch">
        <%
        String nextStatus="";
        String buttonText="";

        switch(order.getStatus()){
            case assigned:
                nextStatus="accepted";
                buttonText="Accept Order";
                break;
            case accepted:
                nextStatus="pickedup";
                buttonText="Picked Up";
                break;
            case pickedup:
                nextStatus="outfordelivery";
                buttonText="Out For Delivery";
                break;
            case outfordelivery:
                nextStatus="delivered";
                buttonText="Mark Delivered";
                break;
            default:
        }
        %>

        <%
        if(order.getStatus().name().equals("delivered")){
        %>
            <div class="completed-banner">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="3" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7"></path>
                </svg>
                <span>Order Delivered Successfully</span>
            </div>
        <%
        } else {
        %>
            <form action="<%=request.getContextPath()%>/UpdateDeliveryStatusServlet" method="post" style="width: 100%; text-align: center;">
                <input type="hidden" name="orderId" value="<%=order.getOrderId()%>">
                <input type="hidden" name="status" value="<%=nextStatus%>">
                <button type="submit" class="action-btn">
                    <%=buttonText%>
                </button>
            </form>
        <%
        }
        %>
    </footer>

</div>

</body>
</html>