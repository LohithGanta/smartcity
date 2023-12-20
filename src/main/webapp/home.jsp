<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title>Home</title>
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
					<source class="demovideo" src="video/hydvideo.mp4"
						type="video/mp4">
				</video>
			</div>
		</c:when>

		<c:when test="${cityname == 'mumbai'}">
			<video autoplay loop muted playsinline id="fullscreen-video"
				style="width: 100%; height: 100%; object-fit: cover; transform: scale(1.00);">
				<source src="video/mumbaivideo.mp4" type="video/mp4">
			</video>
		</c:when>
		<c:when test="${cityname == 'chennai'}">
			<video autoplay loop muted playsinline id="fullscreen-video"
				style="width: 100%; height: 100%; object-fit: cover; transform: scale(1.00);">
				<source src="video/chennaivideo.mp4" type="video/mp4">
			</video>
		</c:when>
		<c:otherwise>
			<!DOCTYPE html>
<html>
  <head>
    <title>Hello, World!</title>
    <link rel="stylesheet" href="styles.css" />
    <style>
      * {
  padding: 0px;
  margin: 0px;
}

body {
  background-color: #ffffff;
  font-family: Verdana, Geneva, sans-serif;
}

.container {
  height: 100vh;
  width: 100%;
  position: relative;
  text-align: center;
  overflow: hidden;
}

.title {
  position: absolute;
  left: 50%;
  top: 50%;
  transform: translate(-50%,-50%);
  z-index: -1;
  color: #141414;
  font-size: 120px;
  font-weight: 600;
}

.title-large {
  height: 130px;
  margin-left: -5px;
  opacity: 0.1;
}

.img-container {
  display: inline-block;
  overflow: hidden;
  margin-left: -2.8px;
  margin-right: -2.8px;
  width: 170px;
  vertical-align: top;
  border-radius: 0px 0px 80px 80px;
  animation-name: flow;
  animation-duration: 4s;
  animation-iteration-count: infinite;
  animation-delay: -2s;
  transition-timing-function: cubic-bezier(0,.57,1,.46);
  box-shadow: 2px 2px 16px 2px rgba(0,0,0,0.5);
}

.second-animation {
  animation-delay: -1.5s;
}

.third-animation {
  animation-delay: -1s; 
}

.fourth-animation {
  animation-delay: -0.5s; 
}

.fifth-animation {
  animation-delay: 0s; 
}

.sixth-animation {
  animation-delay: 0.5s; 
}
  
.seventh-animation {
  animation-delay: 1s;
}

.img {
  object-fit: cover;
  width: 170px;
  height: 100vh;
  margin-top: -60px;
}

.nba {
  margin-top: -20px;
}

@keyframes flow {
  0% {height: 20%; border-radius: 0px 0px 30px 30px;}
  50% {height: 90%; border-radius: 0px 0px 100px 100px;}
  100% {height: 20%; border-radius: 0px 0px 30px 30px;}
}

@media only screen and (max-width: 1200px) {
  #img-7 {
    display: none;
  }
}

@media only screen and (max-width: 1028px) {
  #img-1 {
    display: none;
  }
}

@media only screen and (max-width: 860px) {
  #img-6 {
    display: none;
  }
}
    </style>
  </head>
  <body>
     <div class="container">
  <h1 class="title">SMARTCITY</h1>
  <div id="img-1" class="img-container">   
    <img class="img" src="https://images.unsplash.com/photo-1553307236-8783cc0a3b9e?q=80&w=1000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8Z3JlZW4lMjBuYXR1cmV8ZW58MHx8MHx8fDA%3D">
  </div>
  
  <div class="img-container second-animation">    
    <img class="img" src="https://images.unsplash.com/photo-1523544545175-92e04b96d26b?q=80&w=1000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fHBsYWNlcyUyMHRvJTIwdmlzaXQlMjBpbiUyMGluZGlhfGVufDB8fDB8fHww">
  </div>
  
  <div class="img-container third-animation">    
    <img class="img" src="images/wallpaperflare-cropped.jpg">
  </div>
  
  <div class="img-container fourth-animation">    
    <img class="img nba" src="images/ssmart.jpg">
  </div>

  <div class="img-container fifth-animation">    
    <img class="img" src="https://w0.peakpx.com/wallpaper/694/508/HD-wallpaper-chennai-aerialview-beach-birdseye-india-lighthouse-shore-tamil-nadu.jpg">
  </div>  
  
  <div id="img-6" class="img-container sixth-animation">    
    <img class="img" src="https://images.unsplash.com/photo-1566915682737-3e97a7eed93b?q=80&w=1000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW5kaWFuJTIwdGVtcGxlfGVufDB8fDB8fHww">
  </div>  
    
  <div id="img-7" class="img-container seventh-animation">    
    <img class="img" src="https://images.unsplash.com/photo-1620766165457-a8025baa82e0?q=80&w=1000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bmF0dXJlJTIwb2YlMjBpbmRpYXxlbnwwfHwwfHx8MA%3D%3D">
  </div>
</div>
  </body>
</html>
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
