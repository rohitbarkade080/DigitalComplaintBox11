<%

String email=request.getParameter("email");
String password=request.getParameter("password");

if("rohitbarkade080@gmail.com".equals(email) 
&& "rohit@123".equals(password))
{

response.sendRedirect("adminDashboard.jsp");

}
else
{

out.println("<h3 style='color:red;text-align:center;'>Invalid Admin Login</h3>");

}

%>