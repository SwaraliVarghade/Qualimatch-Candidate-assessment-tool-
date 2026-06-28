<%@page import="com.qualimatch.entity.Candidate"%>
<%@page import="java.util.List"%>
<%@page import="com.qualimatch.entity.Jobs"%>
<%@page import="java.util.List"%>
<%@page import="code.qualimatch.database.Dbconnect"%>
<%@page import="com.qualimatch.dao.Jobsdao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>QualiMatch</title>
<style>
.card {
	background-color: #353E55;
	backdrop-filter: blur(10px);
	box-shadow: 0 8px 32px rgba(0, 0, 0, 0.5);
	transition: transform 0.3s ease;
}

.card:hover {
	transform: scale(1.02);
}

.card-body {
	background-color: #264E70;
	color: white;
	height: 400px;
	display: flex;
	flex-direction: column;
	justify-content: space-around;
	padding: 20px;
	border-radius: 30px;
}

.row {
	width: 98vw;
	margin: 40px auto;
	justify-content: center;
	gap: 20px;
}
p{
	color: white;
}
btn{
	width: 20%;
	background-color: black;
}
a{
	text-decoration: none;
}
</style>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
	<%@ include file="candidatenav.jsp" %>
	<div class="row h-auto" style="margin-top: 20px; margin-left: 20px;">
	<%
    	Candidate user = (Candidate)session.getAttribute("data");
    	int userId = user != null ? user.getUser_id() : 0;
	%>
		<% 
			  Jobsdao dao = new Jobsdao(Dbconnect.getConnect());
			  List<Jobs> list = dao.getAllJobs();
			  for(Jobs s:list){
				  boolean alreadyAttempted = dao.hasAttemptedTest(userId, s.getId());
		  %>
		<div class="col-sm-4">
		
			<div class="card" style="<%= alreadyAttempted ? "opacity: 0.5; pointer-events: none;" : "" %>" >
			
				<div class="card-body">
					<h5 class="card-title" style="color: white;"><%=s.getTitle() %></h5>
					<p class="card-text">Description : <%=s.getJobdesc() %></p>
					<p class="card-text">Qualities : <%=s.getQualities() %></p>
					<p class="card-text">Salary Range : <%=s.getSalary() %><p>     
					<p class="card-text">Experience : <%=s.getExperience() %></p>
					<%if(alreadyAttempted){%>
						<button class="btn btn-secondary" disabled>Already Applied</button>
					<%} else{ %>
					
					<a href="Instruction.jsp?job_id=<%=s.getId()%>&hr_id=<%=s.getHrId()%>&user_id=<%=userId%>" class="btn btn-primary" onclick="return confirm('Before applying, you'll need to take a short assessment. Would you like to continue?')">
   						Apply
					</a>
					<%}%>
				</div>
				
			</div>
			
		</div>
		<%}%>
	</div>
	<%@ include file = "footer.jsp" %>
</body>
</html>
