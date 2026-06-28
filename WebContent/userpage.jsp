<%@page import="com.qualimatch.entity.Candidate"%>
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
    body, html {
        height: 100%;
        margin: 0;
        background: url('your-background.jpg') no-repeat center center fixed;
        background-size: cover;
        font-family: Arial, sans-serif;
    }

    .outer-container {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 81vh;
    }

    .card {
	    width: 80%;
	    height: 60vh;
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
   
   	.d1{
   		display: flex;
        justify-content: center;
        align-items: center;
        }
        
    .btn {
	    transition: all 0.3s ease-in-out;
	    box-shadow: 0 0 0px transparent;
	    border: none;
	    color: #fff;
	    position: relative;
	    overflow: hidden;
	    z-index: 1;
	}
	
	.btn:hover {
	    transform: scale(1.05);
	    /* background-color: #6f42c1 !important; /* nice purple shade */ */
	    box-shadow: 0 0 15px , 0 0 30px ;
	}
	
	.btn::before {
	    content: "";
	    position: absolute;
	    top: 0;
	    left: -100%;
	    width: 100%;
	    height: 100%;
	    background: rgba(255, 255, 255, 0.1);
	    transition: left 0.3s ease-in-out;
	    z-index: 0;
	}
	
	.btn:hover::before {
	    left: 100%;
	}
	h2{
		font-family: 'Times New Roman', Times, serif;
		font-size: 40px;
		color: #E88D67;
	}
	p{
		font-size: 22px;
	}
	#editbtn{
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 20px;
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
		margin-bottom: 8px;
	}
	.spann{
	margin-bottom: 20px;
	}
	.idd{
		color: #FFAB5B;
	}
</style>


</head>
<body>
<%@ include file="candidatenav.jsp"%>
<%
    Candidate user = (Candidate)session.getAttribute("data");
%>

<div class="outer-container">
    <div class="card">
        <div class="data h-25">
            <h2>Welcome, <%= user.getUser_name() %> !!</h2>
			<p><%= user.getEmail() %></p>
            <p>
        </div>
        <div class="data h-50">
        	<div id = "editbtn">
        		<p style="font-size: 24px; color: #E88D67;">Personal Details</p>
        		<a type="button" href = "editUser.jsp?user_id=<%=user.getUser_id() %>" class="btn btn-success" title="Edit"><i class="bi bi-pencil-square"></i></a>
        	</div>
        	<section id = "info">
        		<div class = "desc">
        			<span class="idd">Name</span>
        			<span class ="spann"><%= user.getUser_name() %></span>
        			<span class="idd">Phone No.</span>
        			<span><%= user.getMobile() %></span>
        			      			
        		</div>
        		<div class = "desc">
        			<span class="idd">Address</span>
        			<span class ="spann"><%= user.getAddress() %></span>
        			<span class="idd">Qualification</span>
        			<span><%= user.getQualification() %></span>      			
        		</div>
        		<div class = "desc">
        			<span class="idd">Password</span>
        			<span class ="spann"><%= user.getPassword() %></span>  
        			<span class="idd">Gender</span>
        			<span><%= user.getGender() %></span>
        			
        		</div>
        	</section>
        </div>
        <div class="data h-25 d1">
            <a href="Resultpage.jsp?user_id=<%= user.getUser_id() %>" class="btn btn-primary me-2 w-50 h-50 mx-5" style="align-content: center;">🎯 Notifications</a>
	        <a href="Alljobdisplay.jsp" class="btn btn-success me-2 w-50 h-50 mx-5" style="align-content: center;">🔍 Explore Jobs</a>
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
