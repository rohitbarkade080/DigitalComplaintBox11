<%@ page import="java.sql.*" %>

<%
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
"select * from users where email=? and password=? and role='user'"
);

ps.setString(1,email);
ps.setString(2,password);

ResultSet rs=ps.executeQuery();

if(rs.next()){
response.sendRedirect("userDashboard.jsp");
}
else{
out.println("Invalid Login");
}

}catch(Exception e){
out.println(e);
}
%>