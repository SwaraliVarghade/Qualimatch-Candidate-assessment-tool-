<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored = "false" %>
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
	.new{
		background-color: rgba(0, 0, 0, 0);
		box-shadow: 0px 0px 50px rgba(0, 0, 0, 1);
		backdrop-filter: blur(5px);
		border-radius: 20px;
		display: flex;
		flex-direction: column;
		justify-content: center;
		align-items: center;
	}

	
	input, label, .btnn{
		width: 700px;
	}
	.form-label{
		font-size: 25px;
		font-family: arial;
	}
	.btnn{
		margin-top: 40px;
		height: 50px;
		font-size: 20px;
		font-family: arial;
	}
</style>
<%@ include file="allcss.jsp"%>
</head>
<body>
<%@ include file="HRnavbar.jsp"%>
	<%
    	String msg = (String) session.getAttribute("message");
    	if (msg != null) {
	%>
    <div id="msgAlert" class="alert alert-info text-center"><%= msg %></div>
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
	<div class="row justify-content-center">
    <div class="col-md-5">
        <div class="card-body" style="height: 80vh;">
          <div class="row h-100 p-4">
            <div class="new col-md-12 text-white p-5 d-flex mx-0 frosted-bg">
				<form action = "newaddjobs" method = "post">
					<h1 class = "text-center">Add Job Details</h1>
					<div class="mb-3">
						<label for="exampleInputEmail1" class="form-label" >Job Title</label> 
						<input type="text" class="form-control" name = "title" required>
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Job Description</label>
						<input type="text"  class="form-control" name = "jobdesc" required>
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Salary Range</label>
						<input type="text" class="form-control" name = "salary" required>
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Qualities</label>
						<input type="text" class="form-control" name = "qualities" required>
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Experience</label>
						<input type="text" class="form-control" name = "experience" required>
					</div>
					<input type="hidden" name="hrId" value="<%= session.getAttribute("hrId") %>">
					
					<button type="submit" class="btnn" style="background-color: #4F1C51; color: white;">Submit</button>
				</form>
			</div>
          </div>
      </div>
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