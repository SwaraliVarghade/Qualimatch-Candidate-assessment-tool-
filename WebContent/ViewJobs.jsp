<%@page import="com.qualimatch.entity.Jobs"%>
<%@page import="com.qualimatch.dao.Jobsdao"%>
<%@page import="java.util.List"%>
<%@page import="code.qualimatch.database.Dbconnect"%>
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
	.tab{
		height: 79vh;
		margin: 20px;
	}
	.table{
		box-shadow: 0px 0px 10px rgba(0, 0, 0, 1);
	}
	a{
		color: white;
	}
</style>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
<%@ include file="allcss.jsp"%>
</head>
<body>
<%@ include file="HRnavbar.jsp"%>
	<%
    // Check if HR is logged in
    Integer hrId = (Integer) session.getAttribute("hrId");
    if (hrId == null) {
        response.sendRedirect("HRmain.jsp");
        return;
    }

    // Fetch jobs only for the logged-in HR
    Jobsdao jobsDao = new Jobsdao(Dbconnect.getConnect());
    List<Jobs> list = jobsDao.getalljobs(hrId);

    // Optional session message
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
	<div class = "tab">
		<table class="table table-dark table-bordered table-sm text-center align-middle">
			<colgroup>
    			<col style="width: 5%;">
			    <col style="width: 15%;">
			    <col style="width: 30%;">
			    <col style="width: 10%;">
			    <col style="width: 20%;">
			    <col style="width: 10%;">
			    <col style="width: 10%;">
			</colgroup>
		  <thead>
		    <tr>
		      <th scope="col">Sr. No</th>
		      <th scope="col">Job Title</th>
		      <th scope="col">Job Description</th>
		      <th scope="col">Salary</th>
		      <th scope="col">Qualities</th>
		      <th scope="col">Experience</th>
		      <th scope="col">Action</th>
		    </tr>
		  </thead>
		  <tbody>
		  <%
		  int count = 0;
    		for (Jobs s : list) {
			%>
		    <tr>
		      <th scope="row"><%= ++count %></th>
		      <td><%= s.getTitle() %></td>
		      <td><%= s.getJobdesc()%></td>
		      <td><%= s.getSalary()%></td>
		      <td><%= s.getQualities()%></td>
		      <td><%= s.getExperience()%></td>
		      <td>
		      	<a href = "deleteJobs?id=<%=s.getId() %>" id = "a1" title="delete"><i class="bi bi-trash"></i></a>	
		      	<a href = "editjob.jsp?id=<%=s.getId() %>" id = "a2" title="edit"><i class="bi bi-pencil-square"></i></a>	      
		      </td>
		    </tr>
		    <%
		    }%>
		  </tbody>
		</table>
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