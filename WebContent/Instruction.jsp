<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.qualimatch.entity.Candidate" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exam Instructions - QualiMatch</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <%@ include file="allcss.jsp" %>
    <style>
        .instruction-card {
            background-color: rgba(158, 157, 137);
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.3);
            border-radius: 20px;
            width: 60vw;
            padding: 40px;
        }

        .instruction-card h1 {
            font-size: 36px;
            font-weight: bold;
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
        }

        .list-group-item {
            font-size: 18px;
            padding: 15px 20px;
            border: none;
            border-bottom: 1px solid #eee;
            background-color: transparent;
        }

        .list-group-item:last-child {
            border-bottom: none;
        }

        .modal-footer {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
        }

        .btn-custom {
            font-size: 18px;
            padding: 10px 30px;
            border-radius: 10px;
        }

        .btn-custom:hover {
            transform: scale(1.02);
        }
    </style>
</head>
<body>

<%
    // Fetch job_id and hr_id from query params and store in session
    String jobId = request.getParameter("job_id");
    String hrId = request.getParameter("hr_id");

    if (jobId != null && hrId != null) {
        session.setAttribute("job_id", jobId);
        session.setAttribute("hr_id", hrId);
    }

    // ✅ Get the logged-in user from session
    Candidate user = (Candidate) session.getAttribute("data");
    if (user != null) {
        session.setAttribute("user_id", user.getUser_id());  // ✅ Ensure user_id is stored
    } else {
        response.sendRedirect("candidate.jsp");  // Redirect to login if user not logged in
    }
%>

<%@ include file="candidatenav.jsp" %>

<div class="d-flex justify-content-center align-items-center" style="min-height: 90vh;">
    <div class="instruction-card">
        <h1>📋 Exam Instructions</h1>
        <ul class="list-group list-group-flush">
            <li class="list-group-item">🕒 <strong>Total Duration:</strong> 10 minutes. Timer starts when exam begins.</li>
            <li class="list-group-item">❓ <strong>Number of Questions:</strong> 20 multiple-choice questions.</li>
            <li class="list-group-item">✅ <strong>Marking Scheme:</strong> 
                <ul class="mt-1">
                    <li>🌟 <strong>Best answer:</strong> 10 marks</li>
                    <li>👍 <strong>Good answer:</strong> 5 marks</li>
                    <li>👌 <strong>Average answer:</strong> 3 marks</li>
                    <li>❌ <strong>Bad/Unsuitable answer:</strong> 0 marks</li>
                </ul>
                <span>No negative marking.</span>
            </li>
            <li class="list-group-item">✍️ <strong>Answering:</strong> Select one option per question. You can change answers before submitting.</li>
            <li class="list-group-item">📊 <strong>Question Panel:</strong> The right panel shows:
                <ul>
                    <li>🟢 Attempted</li>
                    <li>⚪ Not Attempted</li>
                </ul>
            </li>
            <li class="list-group-item">⏱️ <strong>Auto-Submission:</strong> Exam will be auto-submitted when time runs out.</li>
            <li class="list-group-item">🚫 <strong>Important:</strong> Do not refresh or press back — it may cause loss of progress.</li>
        </ul>
        <div class="modal-footer mt-4">
            <a href="Alljobdisplay.jsp" class="btn btn-secondary btn-custom">← Back</a>
            <a href="QuizPage.jsp" class="btn btn-primary btn-custom">Start Exam ➤</a>
        </div>
    </div>
</div>

</body>
</html>
