package com.qualimatch.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.qualimatch.entity.Jobs;

public class Jobsdao {
private Connection con;
	
	public Jobsdao(Connection con) {
		super();
		this.con = con;
	}
	
	public boolean insertjobs(Jobs jobs) {
		boolean f = false;
		try {
			String sql  = "insert into jobsdata(title, jobdesc, salary, qualities, experience, hr_id) values (?,?,?,?,?,?)";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, jobs.getTitle());
			ps.setString(2, jobs.getJobdesc());
			ps.setString(3, jobs.getSalary());
			ps.setString(4, jobs.getQualities());
			ps.setString(5, jobs.getExperience());
			ps.setInt(6, jobs.getHrId());
			
			int i = ps.executeUpdate();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return f;
	}
	
	public List<Jobs> getalljobs(int hrId){
		List<Jobs> list = new ArrayList<>();
		Jobs jobs = null;
		try {
			String sql = "select * from jobsdata where hr_id = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, hrId);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				jobs = new Jobs();
				jobs.setId(rs.getInt(1));
				jobs.setTitle(rs.getString(2));
				jobs.setJobdesc(rs.getString(3));
				jobs.setSalary(rs.getString(4));
				jobs.setQualities(rs.getString(5));
				jobs.setExperience(rs.getString(6));
				jobs.setHrId(rs.getInt(7));
				list.add(jobs);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	public List<Jobs> getAllJobs(){
		List<Jobs> list = new ArrayList<>();
		Jobs j = null;
		try {
			String sql = "select * from jobsdata";
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				j = new Jobs();
				j.setId(rs.getInt(1));
				j.setTitle(rs.getString(2));
				j.setJobdesc(rs.getString(3));
				j.setSalary(rs.getString(4));
				j.setQualities(rs.getString(5));
				j.setExperience(rs.getString(6));
				j.setHrId(rs.getInt(7));
				list.add(j);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	public boolean deletejob(int id) {
		boolean f = false;
		try {
			String sql = "delete from jobsdata where id = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, id);
			int i = ps.executeUpdate();
			if(i == 1) {
				f = true;
			}
		}catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}
	
	public Jobs getJobsById(int id) {
		Jobs jobs = null;
		try {
			String sql = "select * from jobsdata where id = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				jobs = new Jobs();
				jobs.setId(rs.getInt(1));
				jobs.setTitle(rs.getString(2));
				jobs.setJobdesc(rs.getString(3));
				jobs.setSalary(rs.getString(4));
				jobs.setQualities(rs.getString(5));
				jobs.setExperience(rs.getString(6));
			}
		}catch(Exception e){
			e.printStackTrace();
		}
		return jobs;
	}
	
	public boolean updatejobsto(Jobs jobs) {
		boolean f = false;
		try {
			String sql = "update jobsdata set title = ?, jobdesc = ?, salary = ?, qualities = ?, experience = ? where id = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, jobs.getTitle());
			ps.setString(2, jobs.getJobdesc());
			ps.setString(3, jobs.getSalary());
			ps.setString(4, jobs.getQualities());
			ps.setString(5, jobs.getExperience());
			ps.setInt(6, jobs.getId());
			
			int i = ps.executeUpdate();
			if(i == 1) {
				f = true;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return f;
	}
	
	public boolean hasAttemptedTest(int userId, int jobId) {
	    boolean attempted = false;
	    String sql = "SELECT 1 FROM user_exam_resp WHERE user_id = ? AND job_id = ? LIMIT 1";
	    try (PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setInt(1, userId);
	        ps.setInt(2, jobId);
	        ResultSet rs = ps.executeQuery();
	        attempted = rs.next();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return attempted;
	}
}
