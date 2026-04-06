package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class GiveMeConnection {
 
		public static Connection GetConnection() throws ClassNotFoundException, SQLException {
			   Class.forName("com.mysql.cj.jdbc.Driver");
			   
			   
			   Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bms?user=root&password=161117");
			   
			   return con;
	}
		
		 
			
			
		

}
