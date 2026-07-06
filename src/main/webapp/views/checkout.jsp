<%@ page import="java.util.*" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.model.Cart" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
Cart cart = (Cart) session.getAttribute("cart");
Map<Integer,CartItem> cartItems = null;

double grandTotal = 0;
double deliveryFees = 40;
double taxes = 20;

if(cart != null){
    cartItems = cart.getItems();
    for(CartItem item : cartItems.values()){
        grandTotal += item.getTotalPrice();
    }
}

double finalAmount = grandTotal + deliveryFees + taxes;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout | Fresh Fare</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
    <style type="text/css">
    /* Container framework layout context */
body {
    background: var(--bg);
    color: var(--text);
    padding: 120px 40px 40px;
    font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
}

/* Multi-pane desktop grid layout framework */
.checkout-container {
    display: grid;
    grid-template-columns: 1fr 420px;
    gap: 40px;
    align-items: flex-start;
}

/* Base Unified Material Cards configuration */
.checkout-main-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 24px;
    padding: 32px;
}

.section-title {
    font-size: 22px;
    font-weight: 800;
    margin-bottom: 8px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.title-icon {
    width: 22px;
    height: 22px;
    color: var(--primary, #22c55e);
}

.items-count {
    color: var(--text-muted);
    font-size: 14px;
    margin-bottom: 24px;
}

/* Left Section: Order itemizations lines */
.order-items-list {
    display: flex;
    flex-direction: column;
}

.order-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 18px 0;
    border-bottom: 1px solid var(--border);
}

.order-item:last-child {
    border-bottom: none;
    padding-bottom: 0;
}

.item-name {
    font-size: 16px;
    font-weight: 700;
    margin-bottom: 4px;
}

.item-details {
    font-size: 13.5px;
    color: var(--text-muted);
}

.item-price {
    font-size: 16px;
    font-weight: 700;
}

/* Right Section: Form option selections layout configuration */
.payment-form {
    margin-top: 24px;
}

.payment-options-group {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

/* Modernized Radio Option Rows */
.payment-option {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 16px;
    border: 1px solid var(--border);
    border-radius: 14px;
    cursor: pointer;
    font-weight: 600;
    font-size: 15px;
    transition: all 0.2s ease;
    background: var(--card-light, #f9fafb);
    position: relative;
}

.payment-option:hover {
    border-color: var(--text-muted);
    background: var(--card);
}

/* System Radio hiding rules */
.payment-option input[type="radio"] {
    position: absolute;
    opacity: 0;
    cursor: pointer;
}

/* Premium Custom Radio Circles blueprint */
.custom-radio {
    width: 20px;
    height: 20px;
    border: 2px solid var(--border);
    border-radius: 50%;
    display: inline-block;
    position: relative;
    flex-shrink: 0;
    transition: all 0.2s ease;
    background: var(--card);
}

.payment-option input[type="radio"]:checked ~ .custom-radio {
    border-color: var(--primary, #22c55e);
    background: var(--primary, #22c55e);
}

.payment-option input[type="radio"]:checked ~ .custom-radio::after {
    content: "";
    position: absolute;
    top: 5px;
    left: 5px;
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: white;
}

.payment-option input[type="radio"]:checked ~ .option-text {
    color: var(--text);
}

/* Right Side Summary Dividers */
.payment-divider {
    border: none;
    border-top: 1px dashed var(--border);
    margin: 24px 0;
}

/* Price breakdown text stacks */
.breakdown-rows {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-bottom: 20px;
}

.breakdown-row {
    display: flex;
    justify-content: space-between;
    font-size: 14px;
    color: var(--text-muted);
}

/* Final Aggregate Check Block */
.total-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: 18px;
    font-weight: 800;
    margin-bottom: 24px;
}

.total-price {
    font-size: 24px;
    color: var(--primary, #22c55e);
}

/* Purchase Submit Trigger elements */
.place-btn {
    width: 100%;
    background: var(--primary, #22c55e);
    color: white;
    border: none;
    padding: 16px;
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

.place-btn:hover {
    filter: brightness(1.06);
    transform: translateY(-1px);
    box-shadow: 0 8px 20px rgba(34, 197, 94, 0.2);
}

.place-btn .icon {
    width: 18px;
    height: 18px;
}

/* Layout Fallback Responsiveness adjustments */
@media (max-width: 992px) {
    .checkout-container {
        grid-template-columns: 1fr;
        gap: 24px;
    }
}

@media (max-width: 576px) {
    body {
        padding: 90px 16px 16px;
    }
    
    .checkout-main-card {
        padding: 20px;
    }
    
    .total-price {
        font-size: 20px;
    }
}
    </style>
</head>
<body>

<jsp:include page="header.jsp"/>

<main class="container">
    <div class="checkout-container">

        <section class="checkout-main-card">
            <h2 class="section-title">
                <svg class="icon title-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                <span>Review Your Order</span>
            </h2>

            <div class="items-count">
                <%= (cartItems != null) ? cartItems.size() : 0 %> item(s) preparing for delivery
            </div>

            <div class="order-items-list">
                <%
                if(cartItems != null) {
                    for(CartItem item : cartItems.values()){
                %>
                    <div class="order-item">
                        <div class="item-meta-block">
                            <h3 class="item-name"><%= item.getName() %></h3>
                            <div class="item-details">Quantity: <strong><%= item.getQuantity() %></strong></div>
                        </div>
                        <div class="item-price">
                            ₹<%= String.format("%.2f", item.getTotalPrice()) %>
                        </div>
                    </div>
                <%
                    }
                }
                %>
            </div>
        </section>

        <aside class="checkout-main-card summary-card">
            <h2 class="section-title">
                <svg class="icon title-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect><line x1="1" y1="10" x2="23" y2="10"></line></svg>
                <span>Select Payment Method</span>
            </h2>

            <form id="checkoutForm" action="<%=request.getContextPath()%>/PlaceOrderServlet" method="post" class="payment-form">

<input type="hidden" id="verifiedPayment" name="verifiedPayment" value="false">
                <div class="payment-options-group">
                    <label class="payment-option">
                        <input type="radio" name="paymentMethod" value="cod" checked>
                        <span class="custom-radio"></span>
                        <span class="option-text">Cash On Delivery (COD)</span>
                    </label>

                      <label class="payment-option">

        <input type="radio"
               name="paymentMethod"
             value="razorpay" >

        <span class="custom-radio"></span>

        <span class="option-text">
            Razorpay (UPI / Cards / Net Banking / Wallet)
        </span>

    </label>
                </div>

                <hr class="payment-divider">

                <div class="breakdown-rows">
                    <div class="breakdown-row">
                        <span>Subtotal</span>
                        <span>₹<%= String.format("%.2f", grandTotal) %></span>
                    </div>
                    <div class="breakdown-row">
                        <span>Delivery & Packing Fees</span>
                        <span>₹<%= String.format("%.2f", deliveryFees) %></span>
                    </div>
                    <div class="breakdown-row">
                        <span>Platform Government Taxes</span>
                        <span>₹<%= String.format("%.2f", taxes) %></span>
                    </div>
                </div>

                <div class="total-row">
                    <span>Amount Payable</span>
                    <span class="total-price">
                       ₹<%= String.format("%.2f", finalAmount) %>
                    </span>
                </div>

                <button type="submit" class="place-btn" id="payButton">
                    <span>Securely Place Order</span>
                    <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="9 11 12 14 22 4"></polyline><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"></path></svg>
                </button>
                
                <% session.setAttribute("totalAmount", finalAmount); %>
            </form>
        </aside>

    </div>
</main>

<script src="https://checkout.razorpay.com/v1/checkout.js"></script>

<script>

document.getElementById("checkoutForm").addEventListener("submit", function(e){

    let paymentMethod =
        document.querySelector("input[name='paymentMethod']:checked").value;

    if(paymentMethod === "razorpay"){

        e.preventDefault();

        fetch("<%=request.getContextPath()%>/CreateRazorpayOrderServlet",{
            method:"POST"
        })
        .then(response => response.json())
        .then(order => {

            openRazorpay(order);

        })
        .catch(error => {

            console.log(error);

            alert("Unable to create Razorpay Order");

        });

    }

});

function openRazorpay(order){

    var options = {

        key : "rzp_test_T8fMbUrbvpTq82",

        amount : order.amount,

        currency : order.currency,

        name : "Fresh Fare",

        description : "Food Order",

        order_id : order.id,

        handler:function(response){

            fetch("<%=request.getContextPath()%>/VerifyPaymentServlet",{

                method:"POST",

                headers:{
                    "Content-Type":"application/x-www-form-urlencoded"
                },

                body:
                "razorpay_order_id="+response.razorpay_order_id+
                "&razorpay_payment_id="+response.razorpay_payment_id+
                "&razorpay_signature="+response.razorpay_signature

            })
            .then(res=>res.text())
            .then(data=>{

                if(data==="SUCCESS"){

                	document.getElementById("verifiedPayment").value = "true";
                	document.getElementById("checkoutForm").submit();

                }
                else{

                    alert("Payment Verification Failed");

                }

            });

        }

  
    
    };

    var rzp = new Razorpay(options);

    rzp.open();

}

</script>

<jsp:include page="footer.jsp"/>


</body>
</html>