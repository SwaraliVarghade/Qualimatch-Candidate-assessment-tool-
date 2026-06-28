package com.qualimatch.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import com.qualimatch.entity.Candidate;
import com.qualimatch.entity.Jobs;
import com.qualimatch.entity.Quiz;
import com.qualimatch.entity.Result;

import code.qualimatch.database.Dbconnect;

public class Quizdao {
	private Connection con;

	public Quizdao(Connection con) {
		super();
		this.con =  con;
	}
	
	public List<Quiz> GetAllQue(){
		List<Quiz> list = new ArrayList<>();
		Quiz q = null;
		try {
			String sql = "select * from exam_question";
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				q = new Quiz();
				q.setQ_id(rs.getInt(1));
				q.setQuestion(rs.getString(2));
				q.setOption1(rs.getString(3));
				q.setOption2(rs.getString(4));
				q.setOption3(rs.getString(5));
				q.setOption4(rs.getString(6));
				q.setOp1_marks(rs.getInt(7));
				q.setOp2_marks(rs.getInt(8));
				q.setOp3_marks(rs.getInt(9));
				q.setOp4_marks(rs.getInt(10));
				list.add(q);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	public boolean saveAnswers(int userId, int jobId, int hrId, String[] answers) {
	    boolean success = false;
	    String sql = "INSERT INTO user_exam_resp (user_id, job_id, hr_id, "
	               + "q1, q2, q3, q4, q5, q6, q7, q8, q9, q10, "
	               + "q11, q12, q13, q14, q15, q16, q17, q18, q19, q20, total, status) "
	               + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

	    try (
	        PreparedStatement ps = this.con.prepareStatement(sql)
	    ) {
	        ps.setInt(1, userId);
	        ps.setInt(2, jobId);
	        ps.setInt(3, hrId);

	        for (int i = 0; i < 20; i++) {
	            ps.setString(i + 4, answers[i]);
	        }
	        ps.setInt(24, 0);
	        ps.setNString(25, "pending");
	        success = ps.executeUpdate() > 0;
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return success;
	}


	public int calculateScore(int userId, int jobId, int hrId) {
	    int totalScore = 0;
	    String fetchQuery = "SELECT * FROM user_exam_resp WHERE user_id = ? AND job_id = ? AND hr_id = ?";
	    String questionQuery = "SELECT op1_marks, op2_marks, op3_marks, op4_marks FROM exam_question WHERE q_id = ?";
	    String updateQuery = "UPDATE user_exam_resp SET total = ?, status = ? WHERE user_id = ? AND job_id = ? AND hr_id = ?";

	    try (
	 
	        PreparedStatement ps = this.con.prepareStatement(fetchQuery)
	    ) {
	        ps.setInt(1, userId);
	        ps.setInt(2, jobId);
	        ps.setInt(3, hrId);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            for (int i = 1; i <= 20; i++) {
	                String selectedOption = rs.getString("q" + i);
	                if (selectedOption == null || selectedOption.equalsIgnoreCase("NA")) continue;

	                try (
	                    PreparedStatement psQ = con.prepareStatement(questionQuery)
	                ) {
	                    psQ.setInt(1, i); // assuming q_id = i
	                    ResultSet rsQ = psQ.executeQuery();

	                    if (rsQ.next()) {
	                        switch (selectedOption.toLowerCase()) {
	                            case "a": totalScore += rsQ.getInt("op1_marks"); break;
	                            case "b": totalScore += rsQ.getInt("op2_marks"); break;
	                            case "c": totalScore += rsQ.getInt("op3_marks"); break;
	                            case "d": totalScore += rsQ.getInt("op4_marks"); break;
	                        }
	                    }
	                }
	            }

	            // Status logic
	            String status = (totalScore >= 150) ? "Qualified" : "Disqualified";

	            try (PreparedStatement updatePs = con.prepareStatement(updateQuery)) {
	                updatePs.setInt(1, totalScore);
	                updatePs.setString(2, status);
	                updatePs.setInt(3, userId);
	                updatePs.setInt(4, jobId);
	                updatePs.setInt(5, hrId);
	                updatePs.executeUpdate();
	            }
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return totalScore;
	}
	
	public List<Quiz> getAllQuestions() {
	    List<Quiz> list = new ArrayList<>();
	    try {
	        String sql = "SELECT * FROM exam_question";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            Quiz que = new Quiz();
	            que.setQ_id(rs.getInt("q_id"));
	            que.setQuestion(rs.getString("question"));
	            que.setOption1(rs.getString("option1"));
	            que.setOption2(rs.getString("option2"));
	            que.setOption3(rs.getString("option3"));
	            que.setOption4(rs.getString("option4"));
	            que.setOp1_marks(rs.getInt("op1_marks"));
	            que.setOp2_marks(rs.getInt("op2_marks"));
	            que.setOp3_marks(rs.getInt("op3_marks"));
	            que.setOp4_marks(rs.getInt("op4_marks"));
	            list.add(que);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}
	
	public Quiz getQuestionById(int q_id) {
		Quiz quiz = null;
		try {
			String sql = "select * from exam_question where q_id = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, q_id);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				quiz = new Quiz();
				quiz.setQ_id(rs.getInt("q_id"));
	            quiz.setQuestion(rs.getString("question"));
	            quiz.setOption1(rs.getString("option1"));
	            quiz.setOp1_marks(rs.getInt("op1_marks"));
	            quiz.setOption2(rs.getString("option2"));
	            quiz.setOp2_marks(rs.getInt("op2_marks"));
	            quiz.setOption3(rs.getString("option3"));
	            quiz.setOp3_marks(rs.getInt("op3_marks"));
	            quiz.setOption4(rs.getString("option4"));
	            quiz.setOp4_marks(rs.getInt("op4_marks"));
			}
		}catch(Exception e){
			e.printStackTrace();
		}
		return quiz;
	}
	
	public boolean updateQuiz(Quiz quiz) {
		boolean f = false;
		try {
			String sql = "update exam_question set question = ?, option1 = ?, option2 = ?, option3 = ?, option4 = ?, op1_marks = ?, op2_marks = ?, op3_marks = ?, op4_marks = ? where q_id = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps = con.prepareStatement(sql);
	        ps.setString(1, quiz.getQuestion());
	        ps.setString(2, quiz.getOption1());
	        ps.setString(3, quiz.getOption2());
	        ps.setString(4, quiz.getOption3());
	        ps.setString(5, quiz.getOption4());
	        ps.setInt(6, quiz.getOp1_marks());
	        ps.setInt(7, quiz.getOp2_marks());
	        ps.setInt(8, quiz.getOp3_marks());
	        ps.setInt(9, quiz.getOp4_marks());
	        ps.setInt(10, quiz.getQ_id());
			
			int i = ps.executeUpdate();
			if(i == 1) {
				f = true;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return f;
	}
	
	public List<Result> getResultsByUserId(int userId) {
	    List<Result> list = new ArrayList<>();
	    String sql = "select j.title, r.total, r.status, r.submitted_at from user_exam_resp r join jobsdata j on r.job_id = j.id where r.user_id = ?";

	    try (PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setInt(1, userId);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            Result result = new Result();
	            result.setJobTitle(rs.getString("title"));
	            result.setScore(rs.getInt("total"));
	            result.setStatus(rs.getString("status"));
	            result.setSubmittedAt(rs.getTimestamp("submitted_at"));
	            list.add(result);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return list;
	}

}