<%@ page contentType="text/html; charset=UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ page language="java"%>
<!DOCTYPE html>
<html>
<head>
<title>Hotel and Rental Booking</title>
<style>
@import
	url('https://fonts.googleapis.com/css?family=Montserrat:400,800');

* {
	box-sizing: border-box;
}

body {
	background: #f6f5f7;
	display: flex;
	justify-content: center;
	align-items: center;
	flex-direction: column;
	font-family: 'Montserrat', sans-serif;
	height: 100vh;
	margin: -20px 0 50px;
}

h1 {
	font-weight: bold;
	margin: 0;
}

h2 {
	text-align: center;
}

p {
	font-size: 14px;
	font-weight: 100;
	line-height: 20px;
	letter-spacing: 0.5px;
	margin: 20px 0 30px;
}

span {
	font-size: 12px;
}

a {
	color: #333;
	font-size: 14px;
	text-decoration: none;
	margin: 15px 0;
}

button {
	border-radius: 20px;
	border: 1px solid #001b65;
	background-color: #001b65;
	color: #FFFFFF;
	font-size: 12px;
	font-weight: bold;
	padding: 12px 45px;
	letter-spacing: 1px;
	text-transform: uppercase;
	transition: transform 80ms ease-in;
}

button:active {
	transform: scale(0.95);
}

button:focus {
	outline: none;
}

button.ghost {
	background-color: transparent;
	border-color: #FFFFFF;
}

form {
	background-color: #FFFFFF;
	display: flex;
	align-items: center;
	justify-content: center;
	flex-direction: column;
	padding: 0 50px;
	height: 100%;
	text-align: center;
}

input {
	background-color: #eee;
	border: none;
	padding: 12px 15px;
	margin: 8px 0;
	width: 100%;
}

.container {
	background-color: #fff;
	border-radius: 10px;
	box-shadow: 0 14px 28px rgba(0, 0, 0, 0.25), 0 10px 10px
		rgba(0, 0, 0, 0.22);
	position: relative;
	overflow: hidden;
	width: 1000px;
	max-width: 100%;
	min-height: 600px;
	margin-left: 100px;
}

.form-container {
	position: absolute;
	top: 0;
	height: 100%;
	transition: all 0.6s ease-in-out;
}

.sign-in-container {
	left: 0;
	width: 50%;
	z-index: 2;
}

.container.right-panel-active .sign-in-container {
	transform: translateX(100%);
}

.sign-up-container {
	left: 0;
	width: 50%;
	opacity: 0;
	z-index: 1;
}

.container.right-panel-active .sign-up-container {
	transform: translateX(100%);
	opacity: 1;
	z-index: 5;
	animation: show 0.6s;
}

@
keyframes show { 0%, 49.99% {
	opacity: 0;
	z-index: 1;
}

50


%
,
100


%
{
opacity


:


1
;


z-index


:


5
;


}
}
.overlay-container {
	position: absolute;
	top: 0;
	left: 50%;
	width: 50%;
	height: 100%;
	overflow: hidden;
	transition: transform 0.6s ease-in-out;
	z-index: 100;
}

.container.right-panel-active .overlay-container {
	transform: translateX(-100%);
}

/* Style the labels to display inline and add some margin for spacing */
label {
	display: inline-block;
	width: 150px;
	margin-right: 10px;
}

/* Style the custom input containers */
.custom-input {
	position: relative;
	display: inline-block;
	width: 400px;
}

/* Style the custom placeholders */
.custom-input .placeholder {
	position: absolute;
	left: 10px;
	top: 10px;
	pointer-events: none;
	color: #888;
}

/* Hide the default browser placeholders */
input[type="date"]::placeholder, input[type="time"]::placeholder {
	visibility: hidden;
}

/* Show custom placeholders when input fields are empty */
input[type="date"]:empty+.placeholder::before, input[type="time"]:empty+.placeholder::before
	{
	content: attr(data-placeholder);
	visibility: visible;
}

.overlay {
	background: #FF416C;
	background: -webkit-linear-gradient(to right, #FF4B2B, #FF416C);
	background: linear-gradient(65.5deg, rgb(23, 205, 205) -15.1%,
		rgb(23, 25, 95) 71.5%);
	background-repeat: no-repeat;
	background-size: cover;
	background-position: 0 0;
	color: #FFFFFF;
	position: relative;
	left: -100%;
	height: 100%;
	width: 200%;
	transform: translateX(0);
	transition: transform 0.6s ease-in-out;
}

.container.right-panel-active .overlay {
	transform: translateX(50%);
}

.overlay-panel {
	position: absolute;
	display: flex;
	align-items: center;
	justify-content: center;
	flex-direction: column;
	padding: 0 40px;
	text-align: center;
	top: 0;
	height: 100%;
	width: 50%;
	transform: translateX(0);
	transition: transform 0.6s ease-in-out;
}

.overlay-left {
	transform: translateX(-20%);
}

.container.right-panel-active .overlay-left {
	transform: translateX(0);
}

.overlay-right {
	right: 0;
	transform: translateX(0);
}

.container.right-panel-active .overlay-right {
	transform: translateX(20%);
}

footer {
	background-color: #222;
	color: #fff;
	font-size: 14px;
	bottom: 0;
	position: fixed;
	left: 0;
	right: 0;
	text-align: center;
	z-index: 999;
}

footer p {
	margin: 10px 0;
}

footer i {
	color: red;
}

footer a {
	color: #3c97bf;
	text-decoration: none;
}

.custom-input select {
	width: 100%;
	padding: 12px 15px;
	background-color: #eee;
	border: none;
	margin: 8px 0;
	appearance: none; /* Remove default arrow icon */
	-webkit-appearance: none;
	-moz-appearance: none;
	cursor: pointer;
}

/* Hide the default browser placeholders */
.custom-input select::placeholder {
	display: none;
}

/* Show custom placeholders when input fields are empty */
.custom-input select:empty+.placeholder::before {
	content: attr(data-placeholder);
	visibility: visible;
}
</style>
</head>
<body>
	<%@ include file="navbar.jsp"%>
	<span class="blink">
		<h3 align=center style="color: red">${message}</h3>
	</span>
	<div class="container" id="container">
		<div class="form-container sign-up-container">
			<form action="inserthotelbooking" method="post">
				<h1>Hotel Booking</h1>
				<input type="text" value="${cdata.name }" name="hotel_name" readonly />
				<input type="text" value="${cdata.contactno}" name="hotel_contact"
					readonly /> <input type="email" value="${cdata.email}"
					placeholder="Customer Email" name="hotel_email" readonly />
				<div class="custom-input">
					<select name="hotel" id="hotel" required>
						<option value="" disabled selected>Select Hotel</option>
						<c:forEach items="${hlist}" var="hotel">
							<option value="${hotel.name}">${hotel.name}</option>
							<!-- Add more vehicle options as needed -->
							</c:forEach>
					</select>
				</div>
				<div class="custom-input">
					<input type="date" id="checkindate" name="hotel_checkindate"
						required> <span class="placeholder"><b>Checkin
							Date</b></span>
				</div>
				<div class="custom-input">
					<input type="time" id="checkintime" name="hotel_checkintime"
						required> <span class="placeholder"><b>Checkin
							Time</b></span>
				</div>
				<div class="custom-input">
					<input type="date" id="checkoutdate" name="hotel_checkoutdate"
						required> <span class="placeholder"><b>Checkout
							Date</b></span>
				</div>
				<div class="custom-input">
					<input type="time" id="checkouttime" name="hotel_checkouttime"
						required> <span class="placeholder"><b>Checkout
							Time</b></span>
				</div>
				<br>
				<button>Book Hotel</button>
			</form>
		</div>
		<div class="form-container sign-in-container">
			<form action="rentalbooking" method="post">
				<h1>Rental Booking</h1>
				<input type="text" value="${cdata.name}" name="rental_name" readonly />
				<input type="text" value="${cdata.contactno }" name="rental_contact"
					readonly /> <input type="email" value="${cdata.email }"
					name="rental_email" readonly /> <input type="text"
					placeholder="Address" name="rental_address" />
				<div class="custom-input">
					<select name="rental_vehicle" id="rental_vehicle" required>
						<option value="" disabled selected>Select Vehicle</option>
						<option value="Car">Car</option>
						<option value="Bike">Bike</option>
						<!-- Add more vehicle options as needed -->
					</select>
				</div>
				<div class="custom-input">
					<input type="date" id="date" name="rental_date" required> <span
						class="placeholder"><b>Date</b></span>
				</div>
				<div class="custom-input">
					<input type="time" id="time" name="rental_time" required> <span
						class="placeholder"><b>Time</b></span>
				</div>
				<button>Book Vehicle</button>
			</form>
		</div>
		<div class="overlay-container">
			<div class="overlay">
				<div class="overlay-panel overlay-left">
					<h1>Rental Booking</h1>
					<p>Enter your details and start your journey with us</p>
					<button class="ghost" id="signIn">Book Vehicle</button>
				</div>
				<div class="overlay-panel overlay-right">
					<h1>Hotel Booking ?</h1>
					<p>Enter your details and start your journey with us</p>
					<button class="ghost" id="signUp">Book Hotel</button>
				</div>
			</div>
		</div>
	</div>
	<script>
    const signUpButton = document.getElementById('signUp');
    const signInButton = document.getElementById('signIn');
    const container = document.getElementById('container');

    signUpButton.addEventListener('click', () => {
    	container.classList.add("right-panel-active");
    });

    signInButton.addEventListener('click', () => {
    	container.classList.remove("right-panel-active");
    });
    </script>
</body>
</html>
