<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Employee Name</title>
<script type='text/javascript'>
    function searchByName(str){
        let xhttp = new XMLHttpRequest();
        xhttp.onreadystatechange = function(){
            if(this.readyState == 4 && this.status == 200){
                document.getElementById("d").innerHTML = this.responseText;
            }
        };
        xhttp.open("GET", "EmployeeSalaryByMonthly.jsp?n=" + str, true);
        xhttp.send();
    }
</script>
</head>
<body>
<%!
    Connection conn;
    PreparedStatement stmt;
    ResultSet rs;
%>
<%
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/employeesalrymanagement", "root", "root");
    if (conn != null) {
        stmt = conn.prepareStatement("SELECT * FROM employeedetail");
        rs = stmt.executeQuery();
%>
<center><input type='text' name='name' value='' style='width:90%;height:50px;' onkeyup="searchByName(this.value)"/></center>
<br><br>
<div id="d">
    <table border='5' align='center' width='60%'>
        <tr>
            <th>id</th>
            <th>name</th>
            <th>department</th>
            <th>joinDate</th>
            <th>primary_mob</th>
            <th>salary</th>
            <th>email</th>
            <th>dob</th>
            <th>gender</th>
            <th>address</th>
        </tr>
        <% 
            while(rs.next()){
        %>
        <tr>
            <td><%=rs.getInt(1)%></td>
            <td><%=rs.getString(2)%></td>
            <td><%=rs.getString(3)%></td>
            <td><%=rs.getString(4)%></td>
            <td><%=rs.getString(5) %></td>
            <td><%=rs.getString(6) %></td>
            <td><%=rs.getString(7) %></td>
            <td><%=rs.getString(8) %></td>
            <td><%=rs.getString(9) %></td>
            <td><%=rs.getString(10) %></td>
        </tr>
        <%	 
            }
        %>
    </table>
    <% 
    } else {
        out.println("<h1>Database is not connected</h1>");
    }
%>
</div>
</body>
</html>
