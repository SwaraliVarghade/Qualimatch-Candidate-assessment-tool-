<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
<title>Footer</title>
<style>
body {
	margin: 0;
	padding: 0;
}
.footer-section {
	background: #151414;
	height: 100px;
	color: #fff;
	font-family: Arial, sans-serif;
	font-size: 12px;
	display: flex;
	flex-direction: column;
	justify-content: space-between;	
}

.footer-top {
	display: flex;
	justify-content: space-around;
	align-items: center;
	height: 100px;
}

.footer-top div {
	text-align: center;
}

.footer-top i {
	margin-right: 5px;
	color: #ff5e14;
}

.footer-bottom {
	background: #202020;
	text-align: center;
	font-size: 15px;
	padding: 5px 0;
}

.footer-bottom a, .font a {
	color: #ff5e14;
	text-decoration: none;
}
.font{
	font-size: 20px;
}
</style>
</head>
<body>
	<footer class="footer-section">
		<div class="footer-top">
			<div class = "font">
				<i class="bi bi-geo-alt-fill"></i></i>Karvenagar, Pune
			</div>
			<div class = "font">
				<i class="bi bi-telephone-fill"></i></i>5689124523
			</div>
			<div class = "font">
				<i class="bi bi-envelope-fill"></i></i>qualimatch@gmail.com
			</div>
			<div class = "font">
				<a href="index.jsp">Home</a> | <a href="admin.jsp">Admin</a> | <a href="HRLogin.jsp">HR</a> | <a href="candidate.jsp">Candidate</a>
			</div>
		</div>
		<div class="footer-bottom">
			&copy; 2025 All Rights Reserved <a href = "#">QualiMatch</a>
		</div>
	</footer>
	<script
		src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"
		integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js"
		integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF"
		crossorigin="anonymous"></script>
</body>
</html>
