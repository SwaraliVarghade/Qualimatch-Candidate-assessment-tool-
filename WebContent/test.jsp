<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Timer Test</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
		  	background-color: #EEEEEE;
		}
		.navbar, .navbar-brand{
			font-size: 30px;
		}
	  	.dropdown-item:active {
	   		background-color: black;
	    	color: #fff;
	  	}
        #timer ,h2{
            font-size: 40px;
            color: white;
        }
    </style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-dark py-3" style="background-color: #1F4172; backdrop-filter: blur(5px); box-shadow: none; position : sticky; top: 0px;">
  		<div class="container-fluid">
    		<a class="navbar-brand" href="#">QualiMatch</a>
    		<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarScroll" aria-controls="navbarScroll" aria-expanded="false" aria-label="Toggle navigation">
      			<span class="navbar-toggler-icon"></span>
    		</button>

   			<div class="collapse navbar-collapse" id="navbarScroll">
      			<ul class="navbar-nav me-auto my-2 my-lg-0 navbar-nav-scroll" style="--bs-scroll-height: 100px;">
        			<li class="nav-item">
          			<a class="nav-link active" aria-current="page" href="#">Exam..!</a>
        			</li>
      			</ul>
      			<div class="ms-auto pe-4">
        			<h2>Time Left: <span id="timer">10:00</span></h2>
      			</div>
    		</div>
  		</div>
	</nav>
        <script>
        window.onload = function () {
            let timeLeft = 10 * 60; // 15 minutes in seconds
            const timerEl = document.getElementById("timer");

            const timerInterval = setInterval(function () {
                let minutes = Math.floor(timeLeft / 60);
                let seconds = timeLeft % 60;

                minutes = minutes < 10 ? "0" + minutes : minutes;
                seconds = seconds < 10 ? "0" + seconds : seconds;

                timerEl.innerText = minutes + ":" + seconds;

                if (timeLeft <= 0) {
                    clearInterval(timerInterval);
                    alert("Time's up!");
                }
                timeLeft--;
            }, 1000);
        };
    </script>
</body>
</html>
