<%@ page import="java.sql.*" %>

<h2>All Complaints</h2>

<table border="1">

<tr>
<th>ID</th>
<th>Subject</th>
<th>Category</th>
<th>Message</th>
<th>Status</th>
<th>Action</th>
</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/complaintdb",
"root",
"pass123456789"
);

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("select * from complaints");

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("subject")%></td>
<td><%=rs.getString("category")%></td>
<td><%=rs.getString("message")%></td>
<td><%=rs.getString("status")%></td>

<td>

<a href="solveComplaint.jsp?id=<%=rs.getInt("id")%>">
Solve
</a>

</td>

</tr>

<%

}

}catch(Exception e){
out.println(e);
}

%>

</table>