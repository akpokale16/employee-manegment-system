<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
        
<%@page import="org.employeesalarymanagement.admin.service.*,java.util.*, org.employeesalarymanagement.admin.model.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style >

 .profile {
            background-color: #fff;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 5px;
            width: 500px;
            margin-left:35%;
            margin-top:5%;
        }
        .profile h1 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }
        .profile table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        .profile table, .profile th, .profile td {
            border: 1px solid #ddd;
        }
        .profile th, .profile td {
            padding: 12px;
            text-align: left;
        }
        .profile th {
            background-color: #f2f2f2;
            color: #333;
        }
        .profile tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        .profile tr:hover {
            background-color: #f1f1f1;
        }
    

</style>
    


</head>
<%@include file="EmployeeDashboard.jsp"%>
<body>

<%! EmployeeModel e; %>

<% 
int eid=Integer.parseInt(session.getAttribute("employeeId").toString());
EmployeeService empService=new EmployeeServiceImpl();
e=empService.getProfile(eid);
%>



  
  <div class="profile">
     
  
   <table>
            <tr>
                <th>Field</th>
                <th>Value</th>
            </tr>
            <tr>
                <td>Employee Name</td>
                <td><%= e.getName()%></td>
            </tr>
            <tr>
                <td>Email</td>
                <td><%= e.getEmail() %></td>
            </tr>
            <tr>
            <tr>
                <td>Primary Comtact</td>
                <td><%= e.getPrimary_contact() %></td>
            </tr>
            <tr>
                <td>Secondary Contact</td>
                <td><%= e.getSalary() %></td>
            </tr>
            <tr>
                <td>Department</td>
                <td><%= e.getDepartment() %></td>
            </tr>
            <tr>
                <td>Birth Date</td>
                <td><%= e.getDob() %></td>
            </tr>
            <tr>
                <td>Join Date</td>
                <td><%= e.getJoin_date() %></td>
            </tr>
            <tr>
                <td>Department</td>
                <td><%= e.getDepartment() %></td>
            </tr>
            <tr>
                <td>Address</td>
                <td><%= e.getAddress() %></td>
            </tr>
        </table>
    </div>
  
 
</body>
</html>