package com.qualimatch.entity;

public class Jobs {
	private int id;
	private String title;
	private String jobdesc;
	private String salary;
	private String qualities;
	private String experience;
	private int hrId;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getJobdesc() {
		return jobdesc;
	}
	public void setJobdesc(String jobdesc) {
		this.jobdesc = jobdesc;
	}
	public String getSalary() {
		return salary;
	}
	public void setSalary(String salary) {
		this.salary = salary;
	}
	public String getQualities() {
		return qualities;
	}
	public void setQualities(String qualities) {
		this.qualities = qualities;
	}
	public String getExperience() {
		return experience;
	}
	public void setExperience(String experience) {
		this.experience = experience;
	} 
	public int getHrId() {
		return hrId;
	}
	public void setHrId(int hrId) {
		this.hrId = hrId;
	}
	
	public Jobs() {
		super();
	}
	
	public Jobs(int id,String title, String jobdesc, String salary,String qualities, String experience) {
		this.id = id;
		this.title = title;
		this.jobdesc = jobdesc;
		this.salary = salary;
		this.qualities = qualities;
		this.experience = experience;
	}	
	
	public Jobs(String title, String jobdesc, String salary,String qualities, String experience) {
		super();
		this.title = title;
		this.jobdesc = jobdesc;
		this.salary = salary;
		this.qualities = qualities;
		this.experience = experience;
	}
}
