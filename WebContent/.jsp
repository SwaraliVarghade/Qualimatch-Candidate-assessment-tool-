<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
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
.container {
	width: 100vw;
	height: 90vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.cbody {
	color: White;
	width: 50vw;
	height: 75vh;
	background-color: rgba(0, 0, 0, 0.5);
	backdrop-filter: blur(5px);
	box-shadow: 0px 0px 10px rgba(0, 0, 0, 1);
	border-radius: 10px;
	display: flex;
	flex-direction: column;
	justify-content: space-around;
	align-items: center;
	padding: 50px 70px 50px 70px;
}

#main {
	font-family: Arial;
	font-size: 70px;
}

input, label, button {
	width: 700px;
}

.form-label {
	font-size: 25px;
	font-family: arial;
}

.btn {
	margin-top: 40px;
	height: 50px;
	font-size: 20px;
	font-family: arial;
	width: 100%;
}
</style>
<%@ include file="allcss.jsp"%>
</head>
<body>
	<%@ include file="candidatenav.jsp"%>
	<%
		String msg = (String) session.getAttribute("message");
	if (msg != null) {
	%>
	<div id="msgAlert" class="alert alert-info text-center"><%=msg%></div>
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
	<div class="container">
		<div class="row justify-content-center">
			<div class="cbody">

				<h1 id="main">Apply For Job</h1>
				<form action="addcandidate" method="post">
					<div class="mb-4 ">
						<label for="exampleInputEmail1" class="form-label col-md-15">Full Name</label>
						<input type="text" class="form-control col-md-15" id="exampleInputEmail1" aria-describedby="emailHelp" name = "cand_name" required>
					</div>
					<div class="data mb-4">
						<label for="exampleInputPassword1" class="form-label">Email Id</label>
						<input type="email" class="form-control" id="exampleInputPassword1" name = "cand_email" required>
					</div>
					<div class="data mb-4">
						<label for="exampleInputPassword1" class="form-label">Contact No.</label>
						<input type="tel" class="form-control" id="exampleInputPassword1" name = "cand_mob" required>
					</div>
					<div class="data mb-4">
						<label for="exampleInputPassword1" class="form-label">Add Resume</label>
						<input type="file" class="form-control" id="exampleInputPassword1" required>
					</div>
					<button type="submit" class="btn" style="background-color: #4F1C51; color: white;">Submit</button>
					<button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#examInstructionsModal">
  						Apply for Exam
					</button>
				</form>
			</div>
		</div>
	</div>
	<div class="modal fade" id="examInstructionsModal" tabindex="-1" aria-labelledby="examInstructionsLabel" aria-hidden="true">
	  <div class="modal-dialog modal-dialog-scrollable modal-lg">
	    <div class="modal-content bg-light text-dark">
	      <div class="modal-header">
	        <h5 class="modal-title fw-bold" id="examInstructionsLabel">📋 Exams Instructions</h5>
	        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	      </div>
	      <div class="modal-body">
	        <ul class="list-group list-group-flush">
	          <li class="list-group-item">🕒 <strong>Total Duration:</strong> 15 minutes. Timer starts when exam begins.</li>
	          <li class="list-group-item">❓ <strong>Number of Questions:</strong> 20 multiple-choice questions.</li>
	          <li class="list-group-item">✅ <strong>Marking Scheme:</strong> 1 mark per correct answer. No negative marking.</li>
	          <li class="list-group-item">✍️ <strong>Answering:</strong> Choose an option. You can change answers before submission.</li>
	          <li class="list-group-item">📊 <strong>Question Panel:</strong> Right panel shows:
	            <ul>
	              <li>🟢 Attempted</li>
	              <li>⚪ Not Attempted</li>
	            </ul>
	          </li>
	          <li class="list-group-item">⏱️ <strong>Auto-Submission:</strong> Auto-submits when timer ends.</li>
	          <li class="list-group-item">🚫 <strong>Do Not Refresh or Press Back:</strong> May cause loss of progress.</li>
	        </ul>
	      </div>
	      <div class="modal-footer">
	        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
	        <a href="test.jsp" class="btn btn-primary" style="font-size: 25px;">Start Exam</a>
	      </div>
	    </div>
	  </div>
	</div>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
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
