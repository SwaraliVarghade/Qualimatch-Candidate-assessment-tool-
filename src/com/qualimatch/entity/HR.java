package com.qualimatch.entity;

public class HR {
	private int id;
	private String hrname;
	private String mobile;
	private String password;
	private String designation;
	
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getHrname() {
		return hrname;
	}
	
	public void setHrname(String hrname) {
		this.hrname = hrname;
	}

	public String getMobile() {
		return mobile;
	}

	public void setMobile(String mobile) {
		this.mobile = mobile;
	}
	
	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getDesignation() {
		return designation;
	}

	public void setDesignation(String designation) {
		this.designation = designation;
	}
	
	public HR() {
		super();
	}

	public HR(int id,String hrname, String mobile, String password,String designation) {
		this.id = id;
		this.hrname = hrname;
		this.mobile = mobile;
		this.password = password;
		this.designation = designation;
	}	
	
	public HR(String hrname, String mobile, String password,String designation) {
		super();
		this.hrname = hrname;
		this.mobile = mobile;
		this.password = password;
		this.designation = designation;
	}
}
