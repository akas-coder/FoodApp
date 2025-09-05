<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    

<!DOCTYPE html>
<html>
<head>
    <title>Order Food - Train Food Ordering</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <style>
   <%@include file="includesmallfile/styleof_orderFood.jsp" %>
  </style>
</head>
<body>

<%@include file="includesmallfile/navbar.jsp" %>


<h1 style="text-align:center; color:#002d72; margin-top:30px;">Menu - Order Delicious Food</h1>

<div class="menu-container">

    <div class="menu-item">
        <img src="https://source.unsplash.com/400x200/?pizza" alt="Pizza">
        <h3>Cheese Pizza</h3>
        <p>Delicious cheesy pizza served hot!</p>
        <form method="post" action="AddToCartServlet">
            <input type="hidden" name="item" value="Cheese Pizza">
            <input type="hidden" name="price" value="199">
            <button class="add-cart" type="submit">Add to Cart</button>
            <button class="buy-now" formaction="BuyNowServlet" type="submit">Buy Now</button>
        </form>
    </div>

    <div class="menu-item">
        <img src="https://source.unsplash.com/400x200/?burger" alt="Burger">
        <h3>Veg Burger</h3>
        <p>Crispy veggie burger with fresh ingredients.</p>
        <form method="post" action="AddToCartServlet">
            <input type="hidden" name="item" value="Veg Burger">
            <input type="hidden" name="price" value="129">
            <button class="add-cart" type="submit">Add to Cart</button>
            <button class="buy-now" formaction="BuyNowServlet" type="submit">Buy Now</button>
        </form>
    </div>

    <div class="menu-item">
        <img src="https://source.unsplash.com/400x200/?biryani" alt="Biryani">
        <h3>Chicken Biryani</h3>
        <p>Spicy and flavorful chicken biryani.</p>
        <form method="post" action="AddToCartServlet">
            <input type="hidden" name="item" value="Chicken Biryani">
            <input type="hidden" name="price" value="249">
            <button class="add-cart" type="submit">Add to Cart</button>
            <button class="buy-now" formaction="BuyNowServlet" type="submit">Buy Now</button>
        </form>
    </div>

</div>

<footer>
    &copy; 2025 Train Food Ordering. All rights reserved.
</footer>

</body>
</html>
