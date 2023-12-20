<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html lang="en">
<head>
<title>Restaurants</title>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
}

@import
	url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,900;1,400;1,900&display=swap')
	;

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Playfair Display', serif;
}

body {
	background: url();
	background-size: cover;
	background-position: right;
	background-attachment: fixed;
}

#header {
	margin: 20px;
}

#header>h1 {
	text-align: center;
	font-size: 3rem;
}

#header>p {
	text-align: center;
	font-size: 1.5rem;
	font-style: italic;
}

.container {
	width: 100vw;
	display: flex;
	justify-content: space-around;
	flex-wrap: wrap;
	padding: 40px 20px;
}

.card {
	display: flex;
	flex-direction: column;
	width: 400px;
	margin-left: -450px; /* Add margin to the left of each card */
    margin-bottom: 20px; /* Add margin to create spacing between cards */
    box-shadow: 0 15px 20px 0 rgba(0, 0, 0, 0.5);
}

.card>div {
	box-shadow: 0 15px 20px 0 rgba(0, 0, 0, 0.5);
}

.card-image {
	width: 400px;
	height: 250px;
}

.card-image>img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	object-position: bottom;
}

.card-text {
	margin: -30px auto;
	margin-bottom: -50px;
	height: 300px;
	width: 300px;
	background-color: #1D1C20;
	color: #fff;
	padding: 20px;
}

.card-meal-type {
	font-style: italic;
}

.card-title {
	font-size: 2.2rem;
	margin-bottom: 20px;
	margin-top: 5px;
}

.card-body {
	font-size: 1.25rem;
}

.card-price {
	width: 80px;
	height: 60px;
	background-color: #970C0A;
	color: #fff;
	margin-left: auto;
	font-size: 3.5rem;
	text-decoration: none;
	display: flex;
	justify-content: center;
	align-items: center;
}

.cards_div{
  width:100%;
  display: grid;
  grid-gap: 50px;
	left:20px;
  grid-template-columns: 360px 360px 360px;
  }

@media (max-width: 768px) {
    .card {
        flex: 0 0 calc(33.33% - 20px); /* Change card width on smaller screens */
        margin-right: 20px;
    }
}


</style>
</head>
<body> 
<%@ include file="navbar.jsp" %>
<div class="cards_div">
<c:forEach items = "${list }" var = "r" >
<div class="container">
    <div class="card">
      <div class="card-image">
        <img src="displayrestaurantimage?id=${r.id}" alt="Restaurant Image" height="300px" width="700px">
      </div>
      <div class="card-text">
        <p class="card-meal-type"><c:out value="${r.type}"></c:out></p>
        <h2 class="card-title"><c:out value="${r.name}"></c:out></h2>
        <p class="card-body">${r.description}</p>
      </div>
      <div><a href="${r.link}" class="card-price" target="_blank">➤</a></div>
    </div>
    </div>
</c:forEach>
</div>


    <script>
    const navbar = document.getElementById('navbar');
    const openBtn = document.querySelector('.open-btn');

    function toggleNavbar() {
      if (navbar.style.left === '-300px' || navbar.style.left === '') {
        navbar.style.left = '0';
        openBtn.classList.add('active');
      } else {
        navbar.style.left = '-300px';
        openBtn.classList.remove('active');
      }
    }

    function closeNavbar() {
      navbar.style.left = '-300px';
      openBtn.classList.remove('active');
    }

    const navLinks = document.querySelectorAll('.navbar a');
    for (const link of navLinks) {
      link.addEventListener('click', closeNavbar);
    }
  </script>
</body>
</html>
