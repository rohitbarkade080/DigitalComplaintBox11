<%@ page import="java.sql.*" %>

<%
String name=request.getParameter("name");
String email=request.getParameter("email");
String password=request.getParameter("password");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/complaintdb",
"root",
"pass123456789"
);

PreparedStatement ps=con.prepareStatement(
"insert into users(name,email,password,role) values(?,?,?,'user')"
);

ps.setString(1,name);
ps.setString(2,email);
ps.setString(3,password);

ps.executeUpdate();

response.sendRedirect("userLogin.html");

}catch(Exception e){
out.println(e);
}
%>