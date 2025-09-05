

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            background: #fffaf0;
        }

        nav {
            background-color: #002d72;
            padding: 15px 30px;
        }

        nav ul {
            list-style: none;
            display: flex;
            margin: 0;
            padding: 0;
        }

        nav ul li {
            margin-right: 25px;
        }

        nav ul li a {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }

        nav ul li a:hover {
            color: #ffd700;
        }

        .container {
            padding: 40px;
        }

        h2 {
            color: #002d72;
            text-align: center;
        }

        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 15px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }

        th {
            background-color: #002d72;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .empty-msg {
            text-align: center;
            color: #999;
            margin-top: 50px;
        }

        footer {
            text-align: center;
            padding: 20px;
            background: #002d72;
            color: white;
            margin-top: 50px;
        }
    </style>
</head>
<body>

<%@include file="includesmallfile/navbar.jsp" %>


<div class="container">
    <h2>My Orders</h2>

    <%
       
        List<Map<String, String>> cart = (List<Map<String, String>>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
    %>
        <p class="empty-msg">Your cart is empty. Go to <a href="orderFood.jsp">Order Food</a> to add items.</p>
    <%
        } else {
    %>
        <table>
            <tr>
                <th>Item</th>
                <th>Price (₹)</th>
                <th>Remove</th>
                <th>Buy Now</th>
            </tr>
            <%
                for (Map<String, String> item : cart) {
            %>
            <tr>
                <td><%= item.get("item") %></td>
                <td><%= item.get("price") %></td>
                <td> <form action="RemoveFromCartServlet" method="post">
                     <input type="hidden" name="itemName" value="<%= item.get("item") %>">
                     <button type="submit">Remove</button>
                     </form>
                </td>
                <td><a href="purchasepage.jsp" class="btn-link">Buy Now</a></td>
                
                
            </tr>
            <%
                }
            %>
        </table>
    <%
        }
    %>
</div>

<footer>
    &copy; 2025 Train Food Ordering. All rights reserved.
</footer>

</body>
</html>

    