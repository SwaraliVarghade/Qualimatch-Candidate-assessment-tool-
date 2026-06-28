<%@page import="code.qualimatch.database.Dbconnect"%>
<%@page import="com.qualimatch.entity.Quiz"%>
<%@page import="java.util.List"%>
<%@page import="com.qualimatch.dao.Quizdao"%>
<%@page import="com.qualimatch.dao.Jobsdao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>QualiMatch</title>
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<style>
	.container{
		padding: 10px;
	}
	.card-body{
		background-color: #FFF2EB;
	}
	.d{
		font-size: 18px;
	}
	.qcontainer{
		display: flex;
		justify-content: space-between; 
	}
</style>
</head>
<body>
	<%@ include file = "navbaradmin.jsp" %>
	
	<div class = "container">
		<a href="adminmain.jsp" class="btn btn-success custom-btn" style="margin-bottom: 15px; font-size: 20px">
		    <i class="bi bi-chevron-left"></i> Back
		</a>

	
	<%
        Quizdao dao = new Quizdao(Dbconnect.getConnect());
        List<Quiz> questions = dao.getAllQuestions();
        if (questions != null && !questions.isEmpty()) {
            for (Quiz q : questions) {
    %>
    <div class="card mb-4">
    	
        <div class="card-body">
        	<div class = "qcontainer">	
        		<h5><%= q.getQ_id() %>. <%= q.getQuestion() %></h5> 
        		<a href="editquestion.jsp?qid=<%= q.getQ_id() %>" class="btn btn-warning btn-sm"><i class="bi bi-pencil-square"></i></a> 
        	</div>
            <ul>
			    <li class = "d">A. <%= q.getOption1() %> <span class="text-muted">(Marks: <%= q.getOp1_marks() %>)</span></li>
			    <li class = "d">B. <%= q.getOption2() %> <span class="text-muted">(Marks: <%= q.getOp2_marks() %>)</span></li>
			    <li class = "d">C. <%= q.getOption3() %> <span class="text-muted">(Marks: <%= q.getOp3_marks() %>)</span></li>
			    <li class = "d">D. <%= q.getOption4() %> <span class="text-muted">(Marks: <%= q.getOp4_marks() %>)</span></li>
			</ul>
			
        </div>
    </div>
    <%
            }
        } else {
    %>
        <p>No questions found in the database.</p>
    <%
        }
    %>
    </div>
	<%@ include file = "footer.jsp" %>
</body>
</html>