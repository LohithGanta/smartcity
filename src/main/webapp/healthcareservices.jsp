<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<title>Health Care Services</title>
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

* {
	box-sizing: border-box;
}

body {
	font-family: "Open Sans", sans-serif;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
	gap: 2rem;
	justify-content: center;
	align-items: center;
	background: hsl(187 40% 98%);
}

img {
	display: block;
	width: 50%;
}

h2 {
	margin: 0;
	font-size: 1.4rem;
}

@media ( min-width : 50em) {
	h2 {
		font-size: 1.8rem;
	}
}

.cta {
	--shadowColor: 187 60% 40%;
	display: flex;
	flex-wrap: wrap;
	background: hsl(179, 49%, 53%);
	max-width: 50rem;
	width: 100%;
	box-shadow: 0.65rem 0.65rem 0 hsl(var(--shadowColor)/1);
	border-radius: 0.8rem;
	overflow: hidden;
	border: 0.5rem solid;
	margin-bottom: 2rem;
	margin-left: 150px;
}

.cta img {
	aspect-ratio: 3/2;
	object-fit: cover;
	flex: 1 1 300px;
	outline: 0.5rem solid;
}

.cta__text-column {
	padding: min(2rem, 5vw) min(2rem, 5vw) min(2.5rem, 5vw);
	flex: 1 0 50%;
}

.cta__text-column>*+* {
	margin: min(1.5rem, 2.5vw) 0 0 0;
}

.cta a {
	display: inline-block;
	color: black;
	padding: 0.5rem 1rem;
	text-decoration: none;
	background: hsl(195, 9%, 91%);
	border-radius: 0.6rem;
	font-weight: 700;
	border: 0.35rem solid;
}
</style>
</head>
<body>
	<%@ include file="navbar.jsp"%>
	<c:forEach items="${hosplist}" var="h">
		<article class="cta">
			<img src="displayhospitalimage?id=${h.id }">
			<div class="cta__text-column">
				<h2><c:out value="${h.name}"></c:out> </h2>
				<p><c:out value="${h.description}" /></p>
				<p>
				<Address><c:out value="${h.address}" /> </Address>
				Phone: <c:out value="${h.phone}"></c:out> <br> Email:<c:out value="${h.email}"></c:out> 
				</p>
				<a
					href="${h.balink }"
					target="_blank">Book Appointment</a> <a
					href="${h.dlink }" target="_blank">Directions</a>
			</div>
		</article>
	</c:forEach>

</body>
</html>
