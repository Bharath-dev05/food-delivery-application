<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant" %>

<%
List<Restaurant> restaurants =
        (List<Restaurant>) request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurant Management</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/admin-restaurant.css">

</head>

<body>
<jsp:include page="admin-header.jsp"/>
<div class="sidebar">

    <h2>FreshFare Admin</h2>

    <a href="#">Dashboard</a>
    <a href="${pageContext.request.contextPath}/restaurants">Restaurants</a>
    <a href="#">Orders</a>
    <a href="#">Users</a>
    <a href="#">Logout</a>

</div>

<div class="main-content">

    <div class="top-bar">

        <h1>Restaurant Management</h1>

        <a href="add-restaurants.jsp"
           class="add-btn">
            + Add Restaurant
        </a>

    </div>

    <div class="table-container">

        <table>

            <thead>

            <tr>
                <th>ID</th>
                <th>Image</th>
                <th>Name</th>
                <th>Cuisine</th>
                <th>Delivery</th>
                <th>Rating</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>

            </thead>

            <tbody>

            <%
            if(restaurants != null){
                for(Restaurant r : restaurants){
            %>

            <tr>

                <td><%= r.getRestaurantId() %></td>

                <td>
                    <img class="restaurant-image"
                    src="<%= r.getRestaurantImageURL() %>">
                </td>

                <td><%= r.getName() %></td>

                <td><%= r.getCuisineType() %></td>

                <td><%= r.getDeliveryTime() %> mins</td>

                <td>⭐ <%= r.getRating() %></td>

                <td>

                    <% if(r.isActive()){ %>

                        <span class="active">
                            Active
                        </span>

                    <% } else { %>

                        <span class="inactive">
                            Inactive
                        </span>

                    <% } %>

                </td>

                <td>

                    <a class="edit-btn"
                    href="${pageContext.request.contextPath}/EditRestaurantServlet?id=<%=r.getRestaurantId()%>">

                        Edit

                    </a>

                    <a class="delete-btn"
                    href="${pageContext.request.contextPath}/DeleteRestaurantServlet?id=<%=r.getRestaurantId()%>">

                        Delete

                    </a>

                </td>

            </tr>

            <%
                }
            }
            %>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>