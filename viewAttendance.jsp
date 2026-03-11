<%@ page import="java.sql.*" %>

<html>

<head>

<style>

body{
font-family:Arial;
background:#f4f6f9;
text-align:center;
}

table{
margin:auto;
margin-top:30px;
border-collapse:collapse;
width:70%;
background:white;
box-shadow:0 5px 15px gray;
}

th{
background:#667eea;
color:white;
padding:10px;
}

td{
padding:10px;
}

</style>

</head>

<body>

<h2>Attendance Records</h2>

<table border="1">

<tr>
<th>Roll No</th>
<th>Date</th>
<th>Status</th>
</tr>

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/attendance","root","Shruthi@2007");

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("select * from attendance");

while(rs.next()){

%>

<tr>

<td><%=rs.getString("rollno")%></td>
<td><%=rs.getString("date")%></td>
<td><%=rs.getString("status")%></td>

</tr>

<%
}
%>

</table>

<br>

<a href="dashboard.jsp">Back</a>

</body>

</html>