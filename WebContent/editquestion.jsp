<%@page import="code.qualimatch.database.Dbconnect"%>
<%@page import="com.qualimatch.entity.Quiz"%>
<%@page import="com.qualimatch.dao.Quizdao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String qidParam = request.getParameter("qid");
    int qid = Integer.parseInt(qidParam);
    Quizdao dao = new Quizdao(Dbconnect.getConnect());
    Quiz quiz = dao.getQuestionById(qid);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Question - QualiMatch</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        .container {
            max-width: 800px;
            margin-top: 40px;
        }
        .card {
            border-radius: 20px;
            box-shadow: 0 0 12px rgba(0,0,0,0.15);
        }
    </style>
</head>
<body>
<%@ include file="navbaradmin.jsp" %>


<div class="container">
    <div class="card p-4">
        <h3 class="mb-4 text-center">Edit Question</h3>
        
        <form action="updatequestion" method="post">
            <input type="hidden" name="qid" value="<%= quiz.getQ_id() %>">
            
            <div class="mb-3">
                <label class="form-label">Question</label>
                <input type="text" name="question" class="form-control" value="<%= quiz.getQuestion() %>" required>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Option A</label>
                    <input type="text" name="option1" class="form-control" value="<%= quiz.getOption1() %>" required>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Marks for A</label>
                    <select name="op1_marks" class="form-select" required>
					    <option value="0"  <%= quiz.getOp1_marks() == 0 ? "selected" : "" %>>0</option>
					    <option value="3"  <%= quiz.getOp1_marks() == 3 ? "selected" : "" %>>3</option>
					    <option value="5"  <%= quiz.getOp1_marks() == 5 ? "selected" : "" %>>5</option>
					    <option value="10" <%= quiz.getOp1_marks() == 10 ? "selected" : "" %>>10</option>
					</select>
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label">Option B</label>
                    <input type="text" name="option2" class="form-control" value="<%= quiz.getOption2() %>" required>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Marks for B</label>
                    <select name="op2_marks" class="form-select" required>
					    <option value="0"  <%= quiz.getOp2_marks() == 0 ? "selected" : "" %>>0</option>
					    <option value="3"  <%= quiz.getOp2_marks() == 3 ? "selected" : "" %>>3</option>
					    <option value="5"  <%= quiz.getOp2_marks() == 5 ? "selected" : "" %>>5</option>
					    <option value="10" <%= quiz.getOp2_marks() == 10 ? "selected" : "" %>>10</option>
					</select>
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label">Option C</label>
                    <input type="text" name="option3" class="form-control" value="<%= quiz.getOption3() %>" required>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Marks for C</label>
                    <select name="op3_marks" class="form-select" required>
					    <option value="0"  <%= quiz.getOp3_marks() == 0 ? "selected" : "" %>>0</option>
					    <option value="3"  <%= quiz.getOp3_marks() == 3 ? "selected" : "" %>>3</option>
					    <option value="5"  <%= quiz.getOp3_marks() == 5 ? "selected" : "" %>>5</option>
					    <option value="10" <%= quiz.getOp3_marks() == 10 ? "selected" : "" %>>10</option>
					</select>
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label">Option D</label>
                    <input type="text" name="option4" class="form-control" value="<%= quiz.getOption4() %>" required>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Marks for D</label>
                    	<select name="op4_marks" class="form-select" required>
	                    	<option value="0"  <%= quiz.getOp4_marks() == 0 ? "selected" : "" %>>0</option>
						    <option value="3"  <%= quiz.getOp4_marks() == 3 ? "selected" : "" %>>3</option>
						    <option value="5"  <%= quiz.getOp4_marks() == 5 ? "selected" : "" %>>5</option>
						    <option value="10" <%= quiz.getOp4_marks() == 10 ? "selected" : "" %>>10</option>
						</select>
                </div>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary">Update Question</button>
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
