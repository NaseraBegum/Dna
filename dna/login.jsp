<%@page language="java" import="java.sql.*" errorPage=""%>
<%@ page import="java.io.*,javax.servlet.http.*,javax.servlet.*"%>
<%
String u,p;
u=request.getParameter("uname");
p=request.getParameter("pwd");

Class.forName("com.mysql.jdbc.Driver");
Connection con= DriverManager.getConnection("jdbc:mysql://localhost:3306/
STUDENTdb","root","123456");
Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select * from login where username='"+u+"'and password='"+p+"'");
if(rs.next())
{
out.println("<h1>Hi"+u+"</h1>");
out.println("<h1>Login Successful</h1>");
out.println("<h1>Welcome to or Website...</h1>");
}
else
{
	out.println("<h1>login unsuccessful</h1>");
	out.println("<h1>Invalid username or password...</h1>");
}
con.close();
%>