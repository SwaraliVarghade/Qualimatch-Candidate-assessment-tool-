<%@page import="com.qualimatch.entity.Jobs"%>
<%@page import="code.qualimatch.database.Dbconnect"%>
<%@page import="com.qualimatch.dao.Jobsdao"%>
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
		int id = Integer.parseInt(request.getParameter("id"));
		Jobsdao dao = new Jobsdao(Dbconnect.getConnect());
		Jobs s = dao.getJobsById(id);
	%>
	<div class="row justify-content-center">
    <div class="col-md-5">
        <div class="card-body" style="height: 80vh;">
          <div class="row h-100 p-4">
            <div class="new col-md-12 text-white p-5 d-flex mx-0 frosted-bg">
				<form action = "updatejobs" method = "post">
					<h1 class = "text-center">Edit Job Details</h1>
					<div class="mb-3">
						<label for="exampleInputEmail1" class="form-label" >Job Title</label> 
						<input type="text" value="<%=s.getTitle() %>" class="form-control" name = "title">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Job Description</label>
						<input type="text" value="<%=s.getJobdesc() %>" class="form-control" name = "jobdesc">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Salary Range</label>
						<input type="text" class="form-control" value="<%=s.getSalary() %>" name = "salary">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Qualities</label>
						<input type="text" class="form-control" value="<%=s.getQualities() %>" name = "qualities">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Experience</label>
						<input type="text" class="form-control" value="<%=s.getExperience() %>" name = "experience">
					</div>
					<input type = "hidden" value="<%=s.getId() %>" name = "id" >
					<button type="submit" class="btnn" style="background-color: #4F1C51; color: white;">Update</button>
				</form>
			</div>
          </div>
      </div>
    </div>
  </div>
</div>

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