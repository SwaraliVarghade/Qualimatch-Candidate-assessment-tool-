<%@page import="com.qualimatch.entity.Candidate"%>
<%@page import="code.qualimatch.database.Dbconnect"%>
<%@page import="com.qualimatch.dao.CandidateDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Qualimatch</title>
	<link
		href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
		rel="stylesheet"
		integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
		crossorigin="anonymous">
	<%@ include file="allcss.jsp"%>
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

	input, label, .btnn, select{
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
</head>

<body>
	<%@ include file="candidatenav.jsp"%>
	<%
		int id = Integer.parseInt(request.getParameter("user_id"));
		CandidateDao dao = new CandidateDao(Dbconnect.getConnect());
		Candidate s = dao.getuser(id);
	%>
	<div class="row justify-content-center">
    <div class="col-md-5">
        <div class="card-body" style="height: 97vh;">
          <div class="row h-100 p-4">
            <div class="new col-md-12 text-white p-5 d-flex mx-0 frosted-bg">
				<form action = "updateuser" method = "post">
					<h1 class = "text-center">Edit Infromation</h1>
					<div class="mb-3">
						<label for="exampleInputEmail1" class="form-label" >Name</label> 
						<input type="text" value="<%=s.getUser_name() %>" class="form-control" name = "user_name">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Address</label>
						<input type="text" value="<%=s.getAddress() %>" class="form-control" name = "address">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Password</label>
						<input type="text" class="form-control" value="<%=s.getPassword() %>" name = "password">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Email Id</label>
						<input type="text" class="form-control" value="<%=s.getEmail() %>" name = "email">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Mobile No.</label>
						<input type="text" class="form-control" value="<%=s.getMobile() %>" name = "mobile">
					</div>
					<div class="mb-3">
						<label for="exampleInputPassword1" class="form-label">Qualification</label>
						<input type="text" class="form-control" value="<%=s.getQualification() %>" name = "qualification">
					</div>
					<label for="exampleInputPassword1" class="form-label">Gender</label>
					<select name="gender" style="height: 40px; border-radius: 5px;">
				        <option value="<%=s.getGender() %>"><%=s.getGender() %></option>
				        <option value="male">Male</option>
				        <option value="female">Female</option>
				        <option value="other">Other</option>
				    </select>
					<input type = "hidden" value="<%=s.getUser_id() %>" name = "user_id" >
					<button type="submit" class="btnn" style="background-color: #4F1C51; color: white;">Update</button>
				</form>
			</div>
          </div>
      </div>
    </div>
  </div>
</div>
	
	<%@ include file="footer.jsp" %>
	
	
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