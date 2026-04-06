package DAO;

import java.security.Timestamp;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import DTO.Customer;
import DTO.Transaction;
import jakarta.security.auth.message.callback.SecretKeyCallback.Request;
import jakarta.servlet.http.HttpSession;

public class DbLogic {
	public static Customer c;
	public static int id;

	public static boolean SignDbLogic(String name, String email, String phone, String password)
			throws ClassNotFoundException, SQLException {
		String iqry = "insert into customer(name,email,phone,password) values (?,?,?,?)";
		Connection con = GiveMeConnection.GetConnection();

		PreparedStatement pstmt = con.prepareStatement(iqry);
		pstmt.setString(1, name);
		pstmt.setString(2, email);
		pstmt.setString(3, phone);
		pstmt.setString(4, password);

		int a = pstmt.executeUpdate();

		if (a > 0) {

			return true;
		}

		else {
			return false;
		}

	}

	public static Customer LoginDbLogic(String email, String password) throws ClassNotFoundException, SQLException {

		String sqry = "select * from customer where email=? and password=?";
		Connection con = GiveMeConnection.GetConnection();
		PreparedStatement pstmt = con.prepareStatement(sqry);
		pstmt.setString(1, email);
		pstmt.setString(2, password);

		ResultSet rs = pstmt.executeQuery();

		if (rs.next()) {
             id=rs.getInt(1);
			String n = rs.getString("name");
			String e = rs.getString("email");
			long ph = rs.getLong("phone");
			String p = rs.getString("password");
			Double balance=rs.getDouble("balance");
			 

//			user object creation
			c = new Customer();

//			setting all the details using setter method
			c.setId(id);
			c.setName(n);
			c.setEmail(e);
			c.setPhone(ph);
			c.setPassword(p);
			c.setBalance(balance);
   
			return c;
		} else {
			return null;
		}

	}
	
	public static Customer DepositeDbLogic(String name,String email,double amount) throws ClassNotFoundException, SQLException {
		
		String uqry="update  customer set balance=balance+ ? where name=? and email=?";
		
		Connection con=GiveMeConnection.GetConnection();
		
		PreparedStatement pstmt=con.prepareStatement(uqry);
		pstmt.setDouble(1, amount);
		pstmt.setString(2, name);
		pstmt.setString(3, email);
		int a=pstmt.executeUpdate();
		if(a>0) {
		 
			String now = String.valueOf(new Time(System.currentTimeMillis()));

			 TransactionDetail(id, "Credited", amount,now );
			 double prvamt=c.getBalance();
			 c.setBalance(amount+prvamt);
			 double amt=c.getBalance();
			
			return c;
		}
		
		else {
			return null;
		}
		
	 
		
	}
	
	public static double BalanceDbLogic() throws ClassNotFoundException, SQLException {
		String sqry="select * from customer where email=?";
Connection con=GiveMeConnection.GetConnection();
		
		PreparedStatement pstmt=con.prepareStatement(sqry);
		pstmt.setString(1, c.getEmail());
		ResultSet rs=pstmt.executeQuery();
		if(rs.next()){
			double b=rs.getDouble("balance");
			return b;
		}
		else {
			return -0.0;
		}
	}
	public static Customer WithdrawDbLogic(String name,String email,double amount) throws ClassNotFoundException, SQLException {
		
		String uqry="update  customer set balance=balance- ? where name=? and email=?";
		
		Connection con=GiveMeConnection.GetConnection();
		
		PreparedStatement pstmt=con.prepareStatement(uqry);
		pstmt.setDouble(1, amount);
		pstmt.setString(2, name);
		pstmt.setString(3, email);
		int a=pstmt.executeUpdate();
		if(a>0) {
			String now = String.valueOf(new Time(System.currentTimeMillis()));

			 TransactionDetail(id, "Debited", amount,now );
			 double prvamt=c.getBalance();
			 c.setBalance(prvamt-amount);
			 double amt=c.getBalance();
			
			return c;
		}
		
		else {
			return null;
		}
		
	 
		
	}
	
	
	public static boolean DiductsenderDbLogic(String name,String email,double amount,Connection con) throws ClassNotFoundException, SQLException {
		 
		
String uqry="update  customer set balance=balance- ? where name=? and email=?";
		
	 
		
		PreparedStatement pstmt=con.prepareStatement(uqry);
		pstmt.setDouble(1, amount);
		pstmt.setString(2, name);
		pstmt.setString(3, email);
		int a=pstmt.executeUpdate();
		if(a>0) {
			
			 double prvamt=c.getBalance();
			 c.setBalance(prvamt-amount);
			 double amt=c.getBalance();
			
			return true;
		}
		
		else {
			return false;
		}
		
	 
		
	}
	
	
	public static boolean   SendReceiver(String email,double amount,Connection con) throws ClassNotFoundException, SQLException {
String uqry="update  customer set balance=balance+ ? where   email=?";
 
System.out.println("Receiver email:"+email);

		
		PreparedStatement pstmt=con.prepareStatement(uqry);
		pstmt.setDouble(1, amount);
 
		pstmt.setString(2, email);
		int a=pstmt.executeUpdate();
		System.out.println(a);
		if(a>0) {
			 
			 
			return true;
		}
		
		else {
			return false;
		}
	}
	public static boolean TransferDbLogic(String name,String Sendermail,String ReciverMail,double amount) throws ClassNotFoundException, SQLException   {
		System.out.println(c.getBalance());
		 if(c.getBalance()>=amount) {
			 Connection con=GiveMeConnection.GetConnection();
				con.setAutoCommit(false);
				 try {
				 
					 
					
					boolean b=DiductsenderDbLogic(name,  Sendermail, amount,con);
					boolean d=SendReceiver(ReciverMail, amount,con);
					System.out.println(b+"b");
					System.out.println(d+"d");
					if(b && d) {
						
						String now = String.valueOf(new Time(System.currentTimeMillis()));

						 TransactionDetail(id, "Credited", amount,now );
						con.commit();
						return true;
					}
					else {
						con.rollback();
						
						return false;
					}
				 } catch (   ClassNotFoundException| SQLException  e) {
					 con.rollback();
					 e.printStackTrace();
						return false;
					 
				 }  
				 finally {
				        con.setAutoCommit(true);  
				        con.close();
				    }
		 }
		 else {
			 return false;
		 }

		
		
		
	}
	
	public static void TransactionDetail(int cid ,String type ,double amount ,String time) throws ClassNotFoundException, SQLException {
		
		String iqry="insert into transaction (CID,TYPE,AMOUNT,DATE) VALUES(?,?,?,?)";
		Connection con=GiveMeConnection.GetConnection();
		PreparedStatement pstmt=con.prepareStatement(iqry);
		pstmt.setInt(1, cid);
		pstmt.setString(2, type);
		pstmt.setDouble(3, amount);
		pstmt.setString(4, time);
		
		pstmt.executeUpdate();
		
	} 
	public static List<Transaction> FetchTransaction()throws ClassNotFoundException, SQLException{
		List<Transaction> l = new ArrayList<Transaction>();
		
		
		String sqry="select * from Transaction where CID=?";
		Connection con=GiveMeConnection.GetConnection();
		PreparedStatement pstmt=con.prepareStatement(sqry);
		pstmt.setInt(1, id);
		ResultSet rs=pstmt.executeQuery();
		while(rs.next()) {
			
			Transaction t=new Transaction();
			t.setTransactionId(rs.getInt("CID"));
			t.setCustomerID(rs.getInt("CID"));
			t.setType(rs.getString("TYPE"));
			t.setAmount(rs.getDouble("AMOUNT"));
			t.setDate(rs.getString("DATE"));
			String Status="Success!";
			 t.setStatus(Status);
			 l.add(t);
			 
			
		}
		
		
   System.out.println(l);
		return l;
	}
	
	public boolean resetPassword(int id,String currentPassword,String newPassword) {
		String iQuery="update customer set password=? where id=? and password =?";
		
		Connection con;
		try {
			con = GiveMeConnection.GetConnection();
			PreparedStatement pstmt=con.prepareStatement(iQuery );
			pstmt.setString(1, newPassword);
			pstmt.setInt(2, id);
			pstmt.setString(3, currentPassword);
			int a=pstmt.executeUpdate();
			if(a>0) {
				return true;
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			 
			e.printStackTrace();
		}
		 
		return false;
		
	}
	public boolean edit(int id ,String name,String email,long phone) {
		String iQuery="update customer set  name=? ,email=? ,phone=? where id=? ";
		Connection con;
		try {
			con = GiveMeConnection.GetConnection();
			PreparedStatement pstmt=con.prepareStatement(iQuery );
			pstmt.setString(1, name);
			pstmt.setString(2, email);
			pstmt.setLong(3, phone);
			pstmt.setInt(4, id);
			int a=pstmt.executeUpdate();
			if(a>0) {
				return true;
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			 
			e.printStackTrace();
		}
		return false;
		
		
	}

}