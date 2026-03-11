<%@ page import="java.sql.*" %>

<html>

<head>

<style>

body{
font-family:Arial;
background:#f4f6f9;
text-align:center;
}

form{
background:white;
padding:30px;
margin:auto;
width:300px;
box-shadow:0 5px 15px gray;
}

input,select{
width:90%;
padding:10px;
margin:10px;
}

button{
background:#667eea;
color:white;
padding:10px;
border:none;
width:95%;
}

</style>

</head>

<body>

<h2>Mark Attendance</h2>

<form method="post">

<input type="text" name="rollno" placeholder="Roll Number">

<input type="date" name="date">

<select name="status">
<option>Present</option>
<option>Absent</option>
</select>

<button>Submit</button>

</form>

<a href="dashboard.jsp">Back</a>

<%

String roll=request.getParameter("rollno");
String date=request.getParameter("date");
String status=request.getParameter("status");

if(roll!=null){

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/attendance","root","Shruthi@2007");

PreparedStatement ps=con.prepareStatement(
"insert into attendance(rollno,date,status) values(?,?,?)");

ps.setString(1,roll);
ps.setString(2,date);
ps.setString(3,status);

ps.executeUpdate();

out.println("<p style='color:green'>Attendance Saved</p>");

}

%>

</body>

</html>