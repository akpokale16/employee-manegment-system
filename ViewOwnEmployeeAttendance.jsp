<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="org.employeesalarymanagement.admin.service.*,java.util.*, org.employeesalarymanagement.admin.model.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
.table {
  position: absolute;
 z-index: 2;
 left: 58%;
 top: 50%;
 transform: translate(-50%,-50%);
 width: 60%; 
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
  
}

.table th {
  background-color: #f2f2f2;
}

.table tbody tr:nth-child(even) {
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
</head>
<body>


<%@include file="EmployeeDashboard.jsp" %>
  <div class="col py-3">
		 <div class="filter">

 </div>
<%! AttendanceModel e; %>
<% 
int eid=Integer.parseInt(session.getAttribute("employeeId").toString());
AttendanceService aService=new AttendanceServiceImpl();
e= aService.getAttendance(eid);
%>

 <table class="table">

  <thead>
   
    <tr>
      <th scope="col"> Id</th>
      <th scope="col">In Time</th>
      <th scope="col">Out Time</th>
      <th scope="col">Date</th>
      <th scope="col">Status</th>
     
     
      
    </tr>
  </thead>
  <tbody>
  
 
	   <tr>
     
      <td><%= e.getId() %></td>
      
        <td><%= e.getInTime() %></td>
         <td><%= e.getOutTime() %></td>
         <td><%= e.getDate() %></td>
          <td><%= e.getStatus() %></td>
            
    
    </tr>
	  
	  

  </tbody>
</table>
		  
	  </div>
   </div>
</div>

</body>
</html>