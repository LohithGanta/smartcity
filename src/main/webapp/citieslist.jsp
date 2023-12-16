<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
  <head>
    <title>SMART  CITIES</title>
    <link rel="stylesheet" href="styles.css" />
    <style>
      :root {
  --card-height: 300px;
  --card-width: calc(var(--card-height) / 1.5);
}
* {
  box-sizing: border-box;
}
body {
  width: 100vw;
  height: 100vh;
  margin: 0;
  display: flex;
  justify-content: center;
  align-items: center;
  background: white;
}
.card {
  width: 350px;
  height: 450px;
  position: relative;
  display: flex;
  justify-content: center;
  align-items: flex-end;
  padding: 0 36px;
  perspective: 2500px;
  margin: 0 50px;
}

.cover-image {
  width: 100%;
  height: 700%;
  object-fit: cover;
}

.wrapper {
  transition: all 0.5s;
  position: absolute;
  width: 100%;
  z-index: -1;
}

.card:hover .wrapper {
  transform: perspective(900px) translateY(-5%) rotateX(25deg) translateZ(0);
  box-shadow: 2px 35px 32px -8px rgba(0, 0, 0, 0.75);
  -webkit-box-shadow: 2px 35px 32px -8px rgba(0, 0, 0, 0.75);
  -moz-box-shadow: 2px 35px 32px -8px rgba(0, 0, 0, 0.75);
}

.wrapper::before,
.wrapper::after {
  content: "";
  opacity: 0;
  width: 100%;
  height: 200px;
  transition: all 0.5s;
  position: absolute;
  left: 0;
}
.wrapper::before {
  top: 0;
  height: 200%;
  background-image: linear-gradient(
    to top,
    transparent 46%,
    rgba(12, 13, 19, 0.5) 68%,
    rgba(12, 13, 19) 97%
  );
}
.wrapper::after {
  bottom: 0;
  opacity: 1;
  background-image: linear-gradient(
    to bottom,
    transparent 46%,
    rgba(12, 13, 19, 0.5) 68%,
    rgba(12, 13, 19) 97%
  );
}

.card:hover .wrapper::before,
.wrapper::after {
  opacity: 1;
}

.card:hover .wrapper::after {
  height: 220px;
}
.title {
  width: 100%;
  transition: transform 0.5s;
}
.card:hover .title {
  transform: translate3d(0%, -50px, 100px);
}

.character {
  width: 100%;
  opacity: 0;
  transition: all 0.5s;
  position: absolute;
  z-index: -1;
}

.card:hover .character {
  opacity: 1;
  transform: translate3d(0%, -30%, 100px);
}
.overlay-text {
    position: absolute;
    top: 0px; /* Adjust this value to your preferred top position */
    left: 20px; /* Adjust this value to your preferred left position */
    color:white; /* Text color in yellow */
    padding: 10px;
    font-size: 33px; /* Larger font size for a painted text effect */
    text-align: left; /* Align the text to the left */
    opacity: 1; /* Set opacity to 1 for full visibility */
    transition: opacity 0.3s;
    font-family: "Pacifico", cursive; /* Use the Pacifico font for painted text effect */
}
.overlay-texte {
    position: absolute;
    top: 0px; /* Adjust this value to your preferred top position */
    left: 55px; /* Adjust this value to your preferred left position */
    color:white; /* Text color in yellow */
    padding: 10px;
    font-size: 35px; /* Larger font size for a painted text effect */
    text-align: left; /* Align the text to the left */
    opacity: 1; /* Set opacity to 1 for full visibility */
    transition: opacity 0.3s;
    font-family: "Pacifico", cursive; /* Use the Pacifico font for painted text effect */
}
    </style>
  </head>
  <body>
  
 <c:forEach items = "${clist}" var = "c" >
    <a href="/home?city=${c.city}" >
  <div class="card">
    <div class="wrapper">
      <div class="overlay-text"><c:out value="${c.citynamestyle}"></c:out>
      </div>
      <img src="displaycityimage1?id=${c.id}" height="400px" class="cover-image" />
    </div>
    <img src="displaycityimage2?id=${c.id}" height="350px" width="200px" class="character" />
  </div>
</a>
</c:forEach>


  </body>
</html>