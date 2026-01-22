<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="org.employeesalarymanagement.admin.service.*,java.util.*, org.employeesalarymanagement.admin.model.*" %>
    


<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Attendance Employee</title>

    <link href="CSS/ViewAttendacne.css" rel="stylesheet"/>
</head>

<style>
.table-container {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    width: 60%;
    height: 400px; /* Set the height as desired */
    overflow: auto;
    min-height:600px;
}

.table {
    width: 100%; 
    border-collapse: collapse;
    border-spacing: 0;
    box-shadow: 0 2px 15px rgba(64,64,64,.7);
    border-radius: 12px 12px 0 0;
    overflow: hidden;
}

.table th,
.table td {
    border: 1px solid #dddddd;
    text-align: left;
    padding: 8px;
    background-color: gray; /* Keep the original background color */
}

.table th {
    background-color: #f2f2f2;
}

.table tbody tr:nth-child(even) {
    background-color: #f2f2f2;
}

.table tbody tr:nth-child(odd) {
    background-color: #f2f2f2;
}

.table tbody tr:hover {
    background-color: #ddd;
}

.table th:nth-child(1),
.table td:nth-child(1) {
    width: 10%;
}

.table th:nth-child(2),
.table td:nth-child(2) {
    width: 30%;
}

.table th:nth-child(3),
.table td:nth-child(3),
.table th:nth-child(4),
.table td:nth-child(4) {
    width: 20%;
    text-align: center;
}
</style>
<body>

<%
    AttendanceService attendService = new AttendanceServiceImpl();
    List<AttendanceModel> list = attendService.getAllAttendance();
%>

<%@include file="adminDashboard.jsp" %>


<div class="col py-3">
    <div class="filter"></div>

   <h1 class="h">Attendance record</h1>

    <div class="table-container">
        <table class="table">
            <thead>
            <tr>
                <th scope="col">Employee ID</th>
                <th scope="col">Date</th>
                <th scope="col">In Time</th>
                <th scope="col">Out Time</th>
                <th scope="col">Status</th>
            </tr>
            </thead>
            <tbody>
            <% for (AttendanceModel attendance : list) { %>
                <tr>
                    <td><%= attendance.getEid() %></td>
                    <td><%= attendance.getDate() %></td>
                    <td><%= attendance.getInTime() %></td>
                    <td><%= attendance.getOutTime() %></td>
                    <td><%= attendance.getStatus() %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
