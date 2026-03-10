<%@ page import="java.sql.*" %>

<%

String id=request.getParameter("id");
String reply=request.getParameter("reply");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/complaintdb",
"root",
"pass123456789"
);

PreparedStatement ps=con.prepareStatement(
"update complaints set reply=?, status='Solved' where id=?"
);

ps.setString(1,reply);
ps.setString(2,id);

ps.executeUpdate();

response.sendRedirect("adminDashboard.jsp");

}catch(Exception e){
out.println(e);
}

%>