package com.qualimatch.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import com.qualimatch.entity.HR;

public class HRdao {
	private Connection con;
	
	public HRdao(Connection con) {
		super();
		this.con = con;
	}
	
	public boolean insertData(HR hr) {
		boolean f = false;
		try {
			String sql  = "insert into allhrdata(hrname, mobile, password, designation) values (?,?,?,?)";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, hr.getHrname());
			ps.setString(2, hr.getMobile());
			ps.setString(3, hr.getPassword());
			ps.setString(4, hr.getDesignation());
			
			int i = ps.executeUpdate();
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return f;
	}
	
	public List<HR> getAllData(){
		List<HR> list = new ArrayList();
		HR hr = null;
		try {
			String sql = "select * from allhrdata";
			PreparedStatement ps = con.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				hr = new HR();
				hr.setId(rs.getInt(1));
				hr.setHrname(rs.getString(2));
				hr.setMobile(rs.getString(3));
				hr.setPassword(rs.getString(4));
				hr.setDesignation(rs.getString(5));
				list.add(hr);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	public boolean DeleteHR(int id) {
		boolean f = false;
		try {
			String sql = "delete from allhrdata where id = ?";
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
	
	public int checkLogin(String hrname, String password) {
	    int hrId = -1; 
	    try {
	        String sql = "SELECT id FROM allhrdata WHERE hrname = ? AND password = ?";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setString(1, hrname);
	        ps.setString(2, password);
	        ResultSet rs = ps.executeQuery();
	        
	        if (rs.next()) {
	            hrId = rs.getInt("id");
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return hrId;
	}

}
