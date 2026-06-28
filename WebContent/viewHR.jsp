<%@page import="com.qualimatch.entity.HR"%>
<%@page import="java.util.List"%>
<%@page import="code.qualimatch.database.Dbconnect"%>
<%@page import="com.qualimatch.dao.HRdao"%>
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
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
<style>
	.tab{
		margin: 20px;
		height: 79vh;
	}
	#a1{
		color: red;
	}
	.table{
		box-shadow: 0px 0px 10px rgba(0, 0, 0, 1);
	}
</style>
<%@ include file="allcss.jsp"%>
</head>
<body>
<%@ include file="navbaradmin.jsp"%>
	<div class = "tab">
		<table class="table table-dark table-sm">
		  <thead>
		    <tr>
		      <th scope="col">HR Id</th>
		      <th scope="col">HR Name</th>
		      <th scope="col">Mobile Number</th>
		      <th scope="col">Password</th>
		      <th scope="col">Designation</th>
		      <th scope="col">Action</th>
		    </tr>
		  </thead>
		  <tbody>
		  <% 
			  HRdao hr = new HRdao(Dbconnect.getConnect());
			  List<HR> list = hr.getAllData();
			  for(HR s:list){
		  %>
		    <tr>
		      <th scope="row"><%=s.getId() %></th>
		      <td><%= s.getHrname() %></td>
		      <td><%= s.getMobile()%></td>
		      <td><%= s.getPassword()%></td>
		      <td><%= s.getDesignation()%></td>
		      <td>
		      <a href = "deletehr?id=<%=s.getId() %>" id = "a1" title="delete"><i class="bi bi-trash3-fill"></i></a>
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