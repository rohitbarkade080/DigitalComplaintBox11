<%@ page import="java.sql.*" %>

<%
String subject=request.getParameter("subject");
String category=request.getParameter("category");
String message=request.getParameter("message");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/complaintdb",
"root",
"pass123456789"
);

PreparedStatement ps=con.prepareStatement(
"insert into complaints(user_id,subject,category,message,status) values(1,?,?,?,'Pending')"
);

ps.setString(1,subject);
ps.setString(2,category);
ps.setString(3,message);

ps.executeUpdate();

out.println("Complaint Submitted Successfully");

}catch(Exception e){
out.println(e);
}
response.sendRedirect("userDashboard.jsp");
%>