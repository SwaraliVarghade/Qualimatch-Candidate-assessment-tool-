package code.qualimatch.database;

import java.sql.Connection;
import java.sql.DriverManager;

public class Dbconnect {
		private static Connection con;
		public static Connection getConnect() {
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				con = DriverManager.getConnection("jdbc:mysql://localhost:3306/qualimatch", "root", "Swarali1805");
			}catch(Exception e) {
				e.printStackTrace();
			}
			return con;
		}
}

