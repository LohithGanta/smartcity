<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title>CITY HomePage</title>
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

.demovideo {
	height: 100vh;
}

.gallery-image {
	width: 49%;
	margin-bottom: 10px;
}

.login-register-button {
	position: absolute;
	top: 20px;
	right: 20px;
	border: none;
	padding: 10px 15px;
	border-radius: 5px;
	cursor: pointer;
	transition: background-color 0.3s, color 0.3s;
	z-index: 3;
}
</style>
</head>
<body>

	<%@ include file="navbar.jsp"%>
	<div class="login-register-button">
		<%@ include file="icon.jsp"%>
	</div>

	<c:choose>
		<c:when test="${cityname == 'hyderabad'}">
			<div style="max-width: 100%; overflow: hidden;">
				<video autoplay loop muted playsinline id="fullscreen-video"
					style="width: 100%; height: auto;">
					<source class="demovideo" src="../video/hydvideo.mp4"
						type="video/mp4">
				</video>
			</div>
		</c:when>

		<c:when test="${cityname == 'mumbai'}">
			<video autoplay loop muted playsinline id="fullscreen-video"
				style="width: 100%; height: 100%; object-fit: cover; transform: scale(1.00);">
				<source src="../video/mumbaivideo.mp4" type="video/mp4">
			</video>
		</c:when>
		<c:when test="${cityname == 'chennai'}">
			<video autoplay loop muted playsinline id="fullscreen-video"
				style="width: 100%; height: 100%; object-fit: cover; transform: scale(1.00);">
				<source src="../video/chennaivideo.mp4" type="video/mp4">
			</video>
		</c:when>
		<c:otherwise>
			<!-- Default content if no or unrecognized city is specified -->
			<h1 align="center">Default Content</h1>
		</c:otherwise>
	</c:choose>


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
  
//script.js
  const slides = document.querySelectorAll('.slide');
let currentIndex = 0;

function showSlide(index) {
slides.forEach((slide, i) => {
  if (i === index) {
    slide.classList.add('active');
  } else {
    slide.classList.remove('active');
  }
});
}

function nextSlide() {
currentIndex = (currentIndex + 1) % slides.length;
showSlide(currentIndex);
}

setInterval(nextSlide, 4000); // Auto slide every 2 seconds
showSlide(currentIndex); // Show initial slide
const video = document.getElementById('fullscreen-video');
const playButton = document.getElementById('play-button');

// Add an event listener to play the video when the play button is clicked
playButton.addEventListener('click', function() {
  video.play()
    .then(() => {
      // Video started playing
      playButton.style.display = 'none'; // Hide the play button
    })
    .catch(function(error) {
      // Handle any additional errors here
    });
});
  
  </script>
</body>
</html>
