<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>User Dashboard</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Segoe UI;
}

body{
background-image:url("images/user-bg.jpg");
background-size:cover;
background-position:center;
min-height:100vh;
}

/* Header */

.header{
background:rgba(0,0,0,0.8);
color:white;
padding:15px 40px;
display:flex;
justify-content:space-between;
align-items:center;
}

.header h2{
font-weight:500;
}

.logout{
background:#dc3545;
padding:8px 18px;
border:none;
border-radius:5px;
color:white;
cursor:pointer;
}

.logout:hover{
background:#b02a37;
}

/* Container */

.container{
width:90%;
margin:auto;
margin-top:40px;
background:rgba(255,255,255,0.95);
padding:25px;
border-radius:10px;
box-shadow:0 0 15px rgba(0,0,0,0.3);
}

/* Button */

.new-btn{
background:#28a745;
padding:10px 20px;
color:white;
text-decoration:none;
border-radius:5px;
}

.new-btn:hover{
background:#1e7e34;
}

/* Table */

table{
width:100%;
border-collapse:collapse;
margin-top:20px;
background:white;
border-radius:8px;
overflow:hidden;
box-shadow:0 0 10px rgba(0,0,0,0.2);
}

th{
background:linear-gradient(45deg,#007bff,#00c6ff);
color:white;
padding:14px;
text-align:left;
}

td{
padding:12px;
border-bottom:1px solid #ddd;
}

tr:nth-child(even){
background:#f8f8f8;
}

tr:hover{
background:#eaf4ff;
}

/* Status */

.status{
padding:5px 12px;
border-radius:20px;
font-size:13px;
color:white;
}

.pending{
background:#dc3545;
}

.solved{
background:#28a745;
}

</style>

</head>

<body>

<div class="header">

<h2>User Dashboard</h2>

<a href="index.html">
<button class="logout">Logout</button>
</a>

</div>

<div class="container">

<h3>My Complaints</h3>

<br>

<a class="new-btn" href="complaintForm.html">
Submit New Complaint
</a>

<table>

<tr>
<th>ID</th>
<th>Subject</th>
<th>Category</th>
<th>Message</th>
<th>Reply</th>
<th>Status</th>
</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/complaintdb",
"root",
"pass123456789"
);

Statement st = con.createStatement();

ResultSet rs = st.executeQuery("select * from complaints");

while(rs.next()){

String status = rs.getString("status");

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("subject")%></td>

<td><%=rs.getString("category")%></td>

<td><%=rs.getString("message")%></td>

<td><%=rs.getString("reply")%></td>

<td>

<%

if(status.equals("Solved")){
%>

<span class="status solved">Solved</span>

<%
}else{
%>

<span class="status pending">Pending</span>

<%
}

%>

</td>

</tr>

<%

}

}catch(Exception e){
out.println(e);
}

%>

</table>

</div>

</body>
</html>