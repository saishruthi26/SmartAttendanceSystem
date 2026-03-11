<%@ page import="java.sql.*" %>

<html>

<head>

<style>

body{
font-family:Arial;
background:#f4f6f9;
display:flex;
justify-content:center;
align-items:center;
height:100vh;
}

.box{
background:white;
padding:40px;
border-radius:10px;
width:350px;
box-shadow:0 10px 20px gray;
text-align:center;
}

input{
width:100%;
padding:10px;
margin:10px;
}

button{
background:#667eea;
color:white;
border:none;
padding:10px;
width:100%;
}

</style>

</head>

<body>

<div class="box">

<h2>Register Student</h2>

<form method="post">

<input type="text" name="name" placeholder="Student Name">

<input type="text" name="rollno" placeholder="Roll Number">

<input type="text" name="department" placeholder="Department">

<button>Register</button>

</form>

<a href="dashboard.jsp">Back</a>

<%

String name=request.getParameter("name");
String roll=request.getParameter("rollno");
String dept=request.getParameter("department");

if(name!=null){

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/attendance","root","Shruthi@2007");

PreparedStatement ps=con.prepareStatement(
"insert into students(name,rollno,department) values(?,?,?)");

ps.setString(1,name);
ps.setString(2,roll);
ps.setString(3,dept);

ps.executeUpdate();

out.println("<p style='color:green'>Student Registered</p>");

}

%>

</div>

</body>
</html>