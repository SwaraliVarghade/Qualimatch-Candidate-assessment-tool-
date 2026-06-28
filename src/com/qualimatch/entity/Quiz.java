package com.qualimatch.entity;

public class Quiz {
	private int q_id, op1_marks, op2_marks, op3_marks, op4_marks;
	private String question, option1, option2, option3, option4;
	public int getQ_id() {
		return q_id;
	}
	public void setQ_id(int q_id) {
		this.q_id = q_id;
	}
	public int getOp1_marks() {
		return op1_marks;
	}
	public void setOp1_marks(int op1_marks) {
		this.op1_marks = op1_marks;
	}
	public int getOp2_marks() {
		return op2_marks;
	}
	public void setOp2_marks(int op2_marks) {
		this.op2_marks = op2_marks;
	}
	public int getOp3_marks() {
		return op3_marks;
	}
	public void setOp3_marks(int op3_marks) {
		this.op3_marks = op3_marks;
	}
	public int getOp4_marks() {
		return op4_marks;
	}
	public void setOp4_marks(int op4_marks) {
		this.op4_marks = op4_marks;
	}
	public String getQuestion() {
		return question;
	}
	public void setQuestion(String question) {
		this.question = question;
	}
	public String getOption1() {
		return option1;
	}
	public void setOption1(String option1) {
		this.option1 = option1;
	}
	public String getOption2() {
		return option2;
	}
	public void setOption2(String option2) {
		this.option2 = option2;
	}
	public String getOption3() {
		return option3;
	}
	public void setOption3(String option3) {
		this.option3 = option3;
	}
	public String getOption4() {
		return option4;
	}
	public void setOption4(String option4) {
		this.option4 = option4;
	}
	public Quiz() {
		super();
		
	}
	public Quiz(int q_id, int op1_marks, int op2_marks, int op3_marks, int op4_marks, String question, String option1,String option2, String option3, String option4) {
		super();
		this.q_id = q_id;
		this.op1_marks = op1_marks;
		this.op2_marks = op2_marks;
		this.op3_marks = op3_marks;
		this.op4_marks = op4_marks;
		this.question = question;
		this.option1 = option1;
		this.option2 = option2;
		this.option3 = option3;
		this.option4 = option4;
	}
	public Quiz(int op1_marks, int op2_marks, int op3_marks, int op4_marks, String question, String option1,String option2, String option3, String option4) {
		super();
		
		this.op1_marks = op1_marks;
		this.op2_marks = op2_marks;
		this.op3_marks = op3_marks;
		this.op4_marks = op4_marks;
		this.question = question;
		this.option1 = option1;
		this.option2 = option2;
		this.option3 = option3;
		this.option4 = option4;
	}
	
	
}
