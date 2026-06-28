<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
	body {
	  	background-image: url('https://i.pinimg.com/736x/70/88/b9/7088b972839207f1d08584706fc18de9.jpg');
	  	background-size: cover;
	  	background-repeat: repeat;
	  	/*background-position: center;  */ 
	}
	.navbar, .navbar-brand{
		font-size: 30px;
	}
  .dropdown-item:active {
    background-color: black;
    color: #fff;
  }
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-dark py-3" style="background-color: rgba(0, 0, 0, 0.5); backdrop-filter: blur(5px); box-shadow: none;">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">QualiMatch</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarScroll"
      aria-controls="navbarScroll" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarScroll">
      <ul class="navbar-nav me-auto my-2 my-lg-0 navbar-nav-scroll" style="--bs-scroll-height: 100px;">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="index.jsp">Home</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="admin.jsp">Admin</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="HRLogin.jsp">HR</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="candidate.jsp">Candidate</a>
        </li>
      </ul>
      <div class="ms-auto pe-4">
        <p class="small text-white mb-0">Your Smart Hiring Partner</p>
      </div>
    </div>
  </div>
</nav>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>