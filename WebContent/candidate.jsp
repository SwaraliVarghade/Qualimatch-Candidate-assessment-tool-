<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>QualiMatch</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
<style>
.container {
	width: 100vw;
	height: 82vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.cbody {
	color: White;
	width: 40vw;
	height: 60vh;
	background-color: rgba(0, 0, 0, 0.5);
	backdrop-filter: blur(5px);
	box-shadow: 0px 0px 10px rgba(0, 0, 0, 1);
	border-radius: 10px;
	display: flex;
	flex-direction: column;
	justify-content: space-around;
	align-items: center;
	padding: 120px 50px 120px 50px;
}

#main {
	font-family: Arial;
	font-size: 70px;
}

input, label, button {
	width: 700px;
}

.form-label {
	font-size: 25px;
	font-family: arial;
}

.btn {
	margin-top: 40px;
	height: 50px;
	font-size: 20px;
	font-family: arial;
	width: 100%;
}
.d1{
	display: flex;;
	justify-content: center;;
	align-items: center;
	font-size: 18px;
}	
</style>
<%@ include file="allcss.jsp"%>
</head>
<body>
	<%@ include file="navbar.jsp"%>
	<%
		String msg = (String) session.getAttribute("message");
	if (msg != null) {
	%>
	<div id="msgAlert" class="alert alert-info text-center"><%=msg%></div>
	<%
		session.removeAttribute("message");
	}
	%>
	<script>
		setTimeout(function() {
			var alert = document.getElementById('msgAlert');
			if (alert) {
				alert.style.display = 'none';
			}
		}, 2000);
	</script>
	<div class="container">
		<div class="row justify-content-center">
			<div class="cbody">

				<h1 id="main">User Login</h1>
				<form action="usercheck" method="post">
					<div class="mb-4 ">
						<label for="exampleInputEmail1" class="form-label col-md-15">Email Id</label>
						<input type="text" class="form-control col-md-15" id="exampleInputEmail1" name="email" aria-describedby="emailHelp" required>
					</div>
					<div class="data mb-4">
						<label for="exampleInputPassword1" class="form-label">Password</label>
						<input type="password" class="form-control" name="password"	id="exampleInputPassword1" required>
					</div>
					<button type="submit" class="btn" style="background-color: #4F1C51; color: white; margin-bottom: 20px;">Submit</button>
					<div class="d1 mb-4">
						<span>Don’t have an account? <a href = "candidateregistration.jsp">Register here</a></span>
					</div>
				</form>
			</div>
		</div>
	</div>
	<%@ include file = "footer.jsp" %>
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