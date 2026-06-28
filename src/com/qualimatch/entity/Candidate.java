package com.qualimatch.entity;

public class Candidate {
	private int user_id;
	private String email;
	private String password;
	private String user_name;
	private String mobile;
	private String qualification;
	private String gender;
	private String address;
	public int getUser_id() {
		return user_id;
	}
	public void setUser_id(int user_id) {
		this.user_id = user_id;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getUser_name() {
		return user_name;
	}
	public void setUser_name(String user_name) {
		this.user_name = user_name;
	}
	public String getMobile() {
		return mobile;
	}
	public void setMobile(String mobile) {
		this.mobile = mobile;
	}
	public String getQualification() {
		return qualification;
	}
	public void setQualification(String qualification) {
		this.qualification = qualification;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	
	public Candidate() {
		super();
	}

	public Candidate(int user_id,String email, String password, String user_name, String mobile, String qualification, String gender, String address) {
		this.user_id = user_id;
		this.email = email;
		this.password = password;
		this.user_name = user_name;
		this.mobile = mobile;
		this.qualification = qualification;
		this.gender = gender;
		this.address = address;
	}	
	
	public Candidate(String email, String password, String user_name, String mobile, String qualification, String gender, String address) {
		super();
		this.email = email;
		this.password = password;
		this.user_name = user_name;
		this.mobile = mobile;
		this.qualification = qualification;
		this.gender = gender;
		this.address = address;
	}
	
}
