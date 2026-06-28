<%@page import="com.qualimatch.entity.Result"%>
<%@page import="java.util.List"%>
<%@page import="code.qualimatch.database.Dbconnect"%>
<%@page import="com.qualimatch.dao.Quizdao"%>
<%@page import="com.qualimatch.entity.Candidate"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>QualiMatch - Result</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
		body, html {
        margin: 0;
        background: url('your-background.jpg') no-repeat center center fixed;
        background-size: cover;
        font-family: Arial, sans-serif;
    }

    .outer-container {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 82vh;
    }

    .card {
	    width: 80%;
	    height: auto;
	    background: rgba(0, 0, 0, 0.2); /* more transparent */
	    color: #fff;
	    box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
	    backdrop-filter: blur(8px);
	    -webkit-backdrop-filter: blur(8px);
	    border-radius: 15px;
	    padding: 20px;
	}


    .data {
        width: 95%;
        height: 25%;
        background: rgba(22, 64, 77, 0.6);
        
        border-radius: 10px;
        margin: 10px auto;
        padding: 15px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
        backdrop-filter: blur(4px);
    }
	
	.data:hover{
		border: 1px solid rgba(255, 255, 255, 0.6);
	}   
   
	h2{
		font-family: 'Times New Roman', Times, serif;
		font-size: 40px;
		color: #E88D67;
	}
	h3{
		font-family: 'Times New Roman', Times, serif;
		font-size: 30px;
		color: #E88D67;
	}
	p{
		font-size: 22px;
	}
	#info{
		display: grid;
		grid-template-columns: 4fr 4fr 4fr;
	}
	.desc{
		display: grid;
	}
	span{
		font-size: 18px;
		font-weight: small;
	}
	.spann{
	margin-bottom: 20px;
	}
	.idd{
		color: #FFAB5B;
	}
	.table td, .table th{
		color: #11324D;
	}
	.intro{
		display: flex;
		justify-content: space-between;
	}
</style>
</head>
<body>
<%@ include file="candidatenav.jsp" %>

<%
	Candidate user = (Candidate)session.getAttribute("data");
	if (user == null) {
    	// Optionally redirect to login if session expired
    	response.sendRedirect("candidate.jsp");
    	return;
	}
	String userIdParam = request.getParameter("user_id");
	int userId = Integer.parseInt(userIdParam);

	Quizdao dao = new Quizdao(Dbconnect.getConnect());
	List<Result> results = dao.getResultsByUserId(userId);
%>
	<div class="outer-container">
    <div class="card">
        <div class="data h-25">
        	<div class = "intro">
            <h2>Hello, <%=user.getUser_name() %>.!👋</h2>
            <a href="userpage.jsp" class="btn btn-success custom-btn" style="margin-bottom: 15px; font-size: 20px">
		    	<i class="bi bi-chevron-left"></i> Back
			</a>
        	</div>
			<p>Email: <%= user.getEmail() %></p>
			<p>Phone: <%= user.getMobile() %></p>
        </div>
        <div class="data h-25">
            <h3>📝 Your Applied Job Results</h3>
		</div>
        <div class="data h-50">
    <% if (results != null && !results.isEmpty()) { %>
    <div class="table-responsive">
        <table class="table table-bordered table-hover text-white data">
            <thead>
                <tr>
                    <th>Job Title</th>
                    <th>Score</th>
                    <th>Status</th>
                    <th>Submitted At</th>
                </tr>
            </thead>
            <tbody>
                <% for (Result r : results) { %>
                <tr>
                    <td><%= r.getJobTitle() %></td>
                    <td><%= r.getScore() %> / 200</td>
                    <td>
                        <span class="badge <%= r.getStatus().equals("Qualified") ? "bg-success" : "bg-danger" %>" style="height: 30px; width: 180px; text-align: center; font-size: 17px;">
    						<%= r.getStatus() %>
						</span>
                    </td>
                    <td><%= r.getSubmittedAt() %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    <% } else { %>
        <p>No results found.</p>
    <% } %>
</div>


    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
