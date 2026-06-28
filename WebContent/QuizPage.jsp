<%@page import="code.qualimatch.database.Dbconnect"%>
<%@page import="java.util.List"%>
<%@page import="com.qualimatch.entity.Quiz"%>
<%@page import="com.qualimatch.dao.Quizdao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>QualiMatch Exam</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
/* Your styles remain unchanged */
.question-box {
  background-color: white;
  border-radius: 10px;
  padding: 20px;
  margin-bottom: 10px;
  box-shadow: 0 0 10px rgba(0,0,0,0.1);
}
.status-box {
  background-color: white;
  padding: 15px;
  border-radius: 10px;
  box-shadow: 0 0 8px rgba(0,0,0,0.1);
  margin-top: 10px;
  position: sticky;
  top: 120px;
}
h5 { font-size: 24px; }
label { font-size: 20px; }
.legend-box {
  width: 120px;
  padding: 8px 12px;
  border-radius: 10px;
  text-align: center;
  font-weight: bold;
  font-size: 16px;
  box-shadow: 0 0 5px rgba(0,0,0,0.1);
}
.legend-box.attempted {
  background-color: #198754;
  color: white;
}
.legend-box.unattempted {
  background-color: #e9ecef;
  color: black;
}
.question-number {
  width: 45px;
  height: 45px;
  background-color: #e9ecef;
  border-radius: 50%;
  font-weight: bold;
  font-size: 18px;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s ease;
  cursor: default;
}
.question-number.attempted {
  background-color: #198754;
  color: white;
}
.question-number:hover {
  transform: scale(1.1);
  box-shadow: 0 0 5px rgba(0,0,0,0.15);
}
</style>
</head>
<body>

<%@include file = "test.jsp" %>

<div class="container-fluid mt-4">
  <div class="row">
    <!-- Left Section: Questions -->
    <div class="col-md-9">
      <form id="examForm" action="submitanswer" method="post">
      <%
          Object jobAttr = session.getAttribute("job_id");
          Object hrAttr = session.getAttribute("hr_id");
          Object userAttr = session.getAttribute("user_id");

          if (jobAttr == null || hrAttr == null || userAttr == null) {
              response.sendRedirect("Instruction.jsp");
              return;
          }

          String job_id = jobAttr.toString();
          String hr_id = hrAttr.toString();
          String user_id = userAttr.toString();
          
          Quizdao dao = new Quizdao(Dbconnect.getConnect());
          List<Quiz> list = dao.GetAllQue();
          for (Quiz s : list) {
      %>
      <div class="question-box">
        <h5><%=s.getQ_id()%>. <%=s.getQuestion()%></h5>
        <div class="form-check">
          <input class="form-check-input" type="radio" name="q<%=s.getQ_id()%>" value="a" data-qno="<%=s.getQ_id()%>">
          <label class="form-check-label"><%=s.getOption1()%></label>
        </div>
        <div class="form-check">
          <input class="form-check-input" type="radio" name="q<%=s.getQ_id()%>" value="b" data-qno="<%=s.getQ_id()%>">
          <label class="form-check-label"><%=s.getOption2()%></label>
        </div>
        <div class="form-check">
          <input class="form-check-input" type="radio" name="q<%=s.getQ_id()%>" value="c" data-qno="<%=s.getQ_id()%>">
          <label class="form-check-label"><%=s.getOption3()%></label>
        </div>
        <div class="form-check">
          <input class="form-check-input" type="radio" name="q<%=s.getQ_id()%>" value="d" data-qno="<%=s.getQ_id()%>">
          <label class="form-check-label"><%=s.getOption4()%></label>
        </div>
      </div>
      <% } %>

      <!-- Hidden fields for IDs -->
      <input type="hidden" name="user_id" value="<%= user_id %>">
      <input type="hidden" name="job_id" value="<%= job_id %>">
      <input type="hidden" name="hr_id" value="<%= hr_id %>">

      <div class="text-center mb-5">
        <button type="submit" class="btn btn-primary" style="width:200px; font-size:18px;">Submit Exam</button>
      </div>
      </form>
    </div>

    <!-- Right Section: Question Status -->
    <div class="col-md-3">
      <div class="status-box">
        <h5 class="text-center mb-3">Question Status</h5>

        <div class="mb-3 d-flex justify-content-around">
          <span class="legend-box attempted">Attempted</span>
          <span class="legend-box unattempted">Unattempted</span>
        </div>

        <div id="statusContainer" class="d-flex flex-wrap gap-2 justify-content-center" style="max-height: 400px; overflow-y: auto;">
          <% for (Quiz s : list) { %>
            <div class="question-number" id="s<%=s.getQ_id()%>" title="Question <%=s.getQ_id()%>">
              <%=s.getQ_id()%>
            </div>
          <% } %>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Script to update status UI -->
<script>
document.addEventListener("DOMContentLoaded", function () {
  const radios = document.querySelectorAll('.form-check-input');

  radios.forEach(radio => {
    radio.addEventListener('change', function () {
      const qno = this.getAttribute('data-qno');
      const statusBox = document.getElementById('s' + qno);
      if (statusBox) {
        statusBox.classList.add('attempted');
      }
    });
  });
});
</script>

</body>
</html>
