
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.io.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Purchase Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 600px;
            margin: auto;
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2 {
            color: #008000;
        }

        .item-details {
            margin-top: 20px;
            text-align: left;
        }

        .payment-options {
            margin-top: 30px;
        }

        .pay-button {
            display: inline-block;
            padding: 12px 25px;
            margin: 10px;
            font-size: 16px;
            color: white;
            background-color: #0070f3;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
        }

        .gpay { background-color: #000; }
        .phonepe { background-color: #5d2c8d; }

        .success-msg {
            color: green;
            font-weight: bold;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Purchase Successful!</h2>

    <%
       session = request.getSession(false);
        List<Map<String, String>> lastPurchase = (List<Map<String, String>>) session.getAttribute("lastPurchase");

        if (lastPurchase != null && !lastPurchase.isEmpty()) {
            for (Map<String, String> item : lastPurchase) {
    %>
        <div class="item-details">
            <p><strong>Item:</strong> <%= item.get("item") %></p>
            <p><strong>Price:</strong> ₹<%= item.get("price") %></p>
        </div>
    <%
            }
        } else {
    %>
        <p>No purchase found.</p>
    <%
        }
    %>

    <div class="payment-options">
        <h3>Pay with:</h3>
        <a href="#" class="pay-button gpay">Google Pay</a>
        <a href="#" class="pay-button phonepe">PhonePe</a>
        <p class="success-msg">Please complete payment using your selected app.</p>
    </div>
</div>

</body>
</html>
    