package com.qualimatch.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.qualimatch.entity.Candidate;
import com.qualimatch.entity.Jobs;

public class CandidateDao {
	private Connection con;
	
	public CandidateDao(Connection con) {
		super();
		this.con = con;
	}
	
	public boolean insertCandidate(Candidate cand) {
		boolean f = false;
		try {
			String sql = "insert into candidate(user_name, email, password, mobile, gender, qualification, address) values (?, ?, ?, ?, ?, ?, ?)";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, cand.getUser_name());
			ps.setString(2, cand.getEmail());
			ps.setString(3, cand.getPassword());
			ps.setString(4, cand.getMobile());
			ps.setString(5, cand.getGender());
			ps.setString(6, cand.getQualification());
			ps.setString(7, cand.getAddress());
			
			int i = ps.executeUpdate();
			System.out.println(i);
			if(i > 0) {
				 f = true;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return f;
	}
	
	public Candidate UserLoginCheck(String email, String password) {
	    Candidate user = null; 
	    try {
	        String sql = "select * from candidate where email = ? and password = ?";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setString(1, email);
	        ps.setString(2, password);
	        ResultSet rs = ps.executeQuery();
	        
	        if (rs.next()) {
	        	user = new Candidate();
	            user.setUser_id(rs.getInt("user_id"));
	            user.setUser_name(rs.getString("user_name"));
	            user.setEmail(rs.getString("email"));
	            user.setPassword(rs.getString("password"));
	            user.setMobile(rs.getString("mobile"));
	            user.setGender(rs.getString("gender"));
	            user.setQualification(rs.getString("qualification"));
	            user.setAddress(rs.getString("address"));
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return user;
	}
	
	public Candidate getuser(int user_id) {
		Candidate user = null;
		try {
			String sql = "select * from candidate where user_id = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, user_id);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				user = new Candidate();
				user.setUser_id(rs.getInt("user_id"));
	            user.setUser_name(rs.getString("user_name"));
	            user.setEmail(rs.getString("email"));
	            user.setPassword(rs.getString("password"));
	            user.setMobile(rs.getString("mobile"));
	            user.setGender(rs.getString("gender"));
	            user.setQualification(rs.getString("qualification"));
	            user.setAddress(rs.getString("address"));
			}
		}catch(Exception e){
			e.printStackTrace();
		}
		return user;
	}
	
	public boolean InsertEditData(Candidate user) {
		boolean f = false;
		try {
			String sql = "update candidate set address = ?, password = ?, email = ?, mobile = ?, qualification = ?, gender = ? where user_id = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, user.getAddress());
			ps.setString(2, user.getPassword());
			ps.setString(3, user.getEmail());
			ps.setString(4, user.getMobile());
			ps.setString(5, user.getQualification());
			ps.setString(6, user.getGender());
			ps.setInt(7, user.getUser_id());
			
			int i = ps.executeUpdate();
			if(i == 1) {
				f = true;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return f;
	}
}
