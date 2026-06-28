<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored = "false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>QualiMatch</title>
<%@ include file = "allcss.jsp" %>
<style>
	.cdata{
		background-color: rgba(0, 0, 0, 0);
		box-shadow: 0px 0px 50px rgba(0, 0, 0, 1);
		backdrop-filter: blur(5px); 
	} 
	.card-body {
    	width: 100%;
    	backdrop-filter: blur(5px);
    	box-shadow: none;
	}
	.data{
		margin: 15px;
		box-shadow: 0px 0px 50px rgba(0, 0, 0, 1);
		border-radius: 10px;
	}
	a{
		
	}
	p{
		font-size: 20px;
	}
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
	.d1{
		height: 50%;
		margin: 10px;
		width: 100%;
		display: flex;
		flex-direction: column;
		justify-content: center;
		align-items: center;
	}
	#bgp {
	    background-image: url('https://i.pinimg.com/736x/48/05/91/4805918df3077a7887637e5a17a6476c.jpg');
	    background-size: cover;
	    background-position: center;
	    background-repeat: no-repeat;
	    border-radius: 30% 70% 70% 30% / 30% 30% 70% 70%;
	}
	
</style>
</head>
<body>
<%@ include file = "navbaradmin.jsp" %>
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
	
	<div class="container p-5" style="width: 100%;">
  <div class="row justify-content-center">
    <div class="cdata col-md-10">
        <div class="card-body" style="height: 80vh;">
          <div class="row h-100 p-4">
            <div class="col-md-6 text-white p-5 d-flex flex-column justify-content-center mx-0 frosted-bg">
	              <div class="data col-md-12 bg-secondary p-3">
	        		<a href = "addHR.jsp" style="font-size: 33px; text-decoration: none; color: white;">Add HR</a>
	        		<p>Manage hiring and employee needs</p>
	      		  </div>
	      		  <div class="data col-md-12 bg-secondary p-3">
	        		<a href = "viewHR.jsp" style="font-size: 33px; text-decoration: none; color: white;">View All HR list</a>
	        		<p>Access complete HR records</p>
	      		  </div>
	      		  <div class="data col-md-12 bg-secondary p-3">
	        		<a href = "AllCandidates.jsp" style="font-size: 33px; text-decoration: none; color: white;">Candidates</a>
	        		<p>See Details of All Candidates</p>
	      		  </div>
	      		  <div class="data col-md-12 bg-secondary p-4">
	        		<a href = "hrQuizpage.jsp" style="font-size: 33px; text-decoration: none; color: white;">Quiz</a>
	        		<p>Take a look to Quiz question</p>
	      		  </div>
            </div>
            <div class="new col-md-6 text-white p-5 d-flex mx-0 bg-secondary">
    				<div class = "d1" id = "bgp"></div>
    				<div class = "d1">
    					<h3>Hello Sir / Ma'am</h3>
    					<p>Welcome Back.....</p>
    				</div>
			</div>

          </div>
      </div>
    </div>
  </div>
</div>
<%@ include file = "footer.jsp" %>
</body>
</html>