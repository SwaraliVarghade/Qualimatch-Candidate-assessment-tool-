<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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
	.container{
		width: 100vw;
		height: 82vh;
		display: flex;
		justify-content: center;
		align-items: center;
	}
	.cbody{
		color: White;
		width: 70vw;
		height: 50vh;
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
	#main{
		font-family: Arial;
		font-size: 70px;
	}
</style>
<%@ include file = "allcss.jsp" %>
</head>
<body>
	<%@ include file = "navbar.jsp" %>
	<div class = "container">
		<div class = "cbody">
			<h1 id = "main">QualiMatch</h1>
			<h3>Where Qualifications Meet Opportunity</h3>
			<p style="font-size: 17px">At QualiMatch, we bridge the gap between talent and opportunity. Our intelligent candidate assessment platform helps HR professionals make smarter, faster, and more reliable hiring decisions. By evaluating skills, aptitude, and potential, we ensure that only the most qualified candidates are matched with the right roles—creating a win-win for both organizations and applicants. Discover a new standard in recruitment, where qualifications truly meet opportunity.</p>
		</div>
	</div>
	<%@ include file = "footer.jsp" %>
</body>
</html>