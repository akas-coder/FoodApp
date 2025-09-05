<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Train Food Ordering - Home</title>
    <!-- Font Awesome CDN for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
       <%@ include file="includesmallfile/styleof_Home.jsp" %>
  </style>
</head>
<body>

<%@include file="includesmallfile/navbar.jsp" %>

<div class="container">
    <h1>Welcome to Train Food Ordering System</h1>
    <p>Enjoy fresh, delicious meals delivered right to your train seat while you travel!</p>
    <a class="cta-button" href="orderFood.jsp">Order Now</a>
</div>

<div class="main-content">
    <img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=60" alt="Food delivery on train">
    <div class="text-content">
        <h2>How It Works</h2>
        <p>
            Order your favorite food from our wide selection of partner restaurants. Enter your train and seat details, and our delivery team will ensure your meal reaches you at the next station—hot and fresh!
        </p>
        <p>
            Whether you're craving Indian, Chinese, or Continental, we have it all. Traveling just got tastier!
        </p>
    </div>
</div>

<footer>
    &copy; 2025 Train Food Ordering. All rights reserved.
</footer>

</body>
</html>
