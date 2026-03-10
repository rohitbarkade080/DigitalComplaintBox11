<%@ page import="java.sql.*" %>

<%
Connection con=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/complaintdb",
"root",
"pass123456789"
);

}catch(Exception e){
out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Segoe UI;
}

/* Layout */

body{
display:flex;
background:#f4f6f9;
}

/* Sidebar */

.sidebar{
width:220px;
background:#343a40;
color:white;
height:100vh;
padding:20px;
}

.sidebar h2{
margin-bottom:30px;
}

.sidebar a{
display:block;
color:white;
text-decoration:none;
padding:10px;
margin:10px 0;
border-radius:5px;
}

.sidebar a:hover{
background:#495057;
}

/* Main */

.main{
flex:1;
padding:30px;
}

/* Header */

.topbar{
display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:20px;
}

.logout{
background:#dc3545;
color:white;
border:none;
padding:8px 15px;
border-radius:5px;
cursor:pointer;
}

/* Cards */

.cards{
display:flex;
gap:20px;
margin-bottom:30px;
}

.card{
flex:1;
padding:20px;
border-radius:8px;
color:white;
text-align:center;
}

.card1{background:#007bff;}
.card2{background:#ffc107;}
.card3{background:#28a745;}

.card p{
font-size:28px;
margin-top:10px;
}

/* Table */

table{
width:100%;
border-collapse:collapse;
background:white;
box-shadow:0 0 10px rgba(0,0,0,0.2);
}

th{
background:#343a40;
color:white;
padding:12px;
}

td{
padding:10px;
border-bottom:1px solid #ddd;
}

tr:hover{
background:#f1f1f1;
}

/* Status */

.pending{
color:red;
font-weight:bold;
}

.solved{
color:green;
font-weight:bold;
}

/* Buttons */

.solve-btn{
background:#28a745;
border:none;
color:white;
padding:5px 12px;
border-radius:5px;
cursor:pointer;
}

.reply-input{
width:120px;
padding:5px;
}

.reply-btn{
background:#007bff;
color:white;
border:none;
padding:5px 10px;
border-radius:5px;
cursor:pointer;
}

</style>

</head>

<body>

<div class="main">

<div class="topbar">

<h2>Admin Dashboard</h2>

<a href="index.html">
<button class="logout">Logout</button>
</a>

</div>

<div class="cards">

<div class="card card1">
<h3>Total Complaints</h3>
<p>

<%
Statement st1=con.createStatement();
ResultSet rs1=st1.executeQuery("select count(*) from complaints");

if(rs1.next()){
out.print(rs1.getInt(1));
}
%>

</p>
</div>

<div class="card card2">
<h3>Pending</h3>
<p>

<%
Statement st2=con.createStatement();
ResultSet rs2=st2.executeQuery("select count(*) from complaints where status='Pending'");

if(rs2.next()){
out.print(rs2.getInt(1));
}
%>

</p>
</div>

<div class="card card3">
<h3>Solved</h3>
<p>

<%
Statement st3=con.createStatement();
ResultSet rs3=st3.executeQuery("select count(*) from complaints where status='Solved'");

if(rs3.next()){
out.print(rs3.getInt(1));
}
%>

</p>
</div>

</div>

<h3>All Complaints</h3>

<table>

<tr>
<th>ID</th>
<th>Subject</th>
<th>Category</th>
<th>Message</th>
<th>Status</th>
<th>Reply</th>
<th>Action</th>
</tr>

<%

Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select * from complaints");

while(rs.next()){

String status=rs.getString("status");

%>

<tr>

<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("subject")%></td>
<td><%=rs.getString("category")%></td>
<td><%=rs.getString("message")%></td>

<td>

<%
if(status.equals("Solved")){
%>

<span class="solved">Solved</span>

<%
}else{
%>

<span class="pending">Pending</span>

<%
}
%>

</td>

<td>

<form action="replyComplaint.jsp" method="post">

<input type="hidden" name="id" value="<%=rs.getInt("id")%>">

<input class="reply-input" type="text" name="reply">

<button class="reply-btn">Reply</button>

</form>

</td>

<td>

<a href="solveComplaint.jsp?id=<%=rs.getInt("id")%>">
<button class="solve-btn">Solve</button>
</a>

</td>

</tr>

<%
}
%>

</table>

</div>

</body>
</html>