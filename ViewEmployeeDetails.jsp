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
.ajax{
	width:320px;
	height:40px;
	margin-left:650px;
	margin-top:100px;
}
</style>
 <script src='validate.js' type='text/javascript'>
 	
 </script>
</head>
<body>
<%!
EmployeeService empService = new EmployeeServiceImpl();
%>
<%@include file="adminDashboard.jsp" %>
  <div class="col py-3">
		 <div class="filter">

 </div>
 
<input type='text' name='search' id='s' class='ajax' onkeyup='searchByName(this.value)'/>
 <table class="table">

  <thead>
   
    <tr>
      <th scope="col">Sr.No</th>
      <th scope="col">Employee Name</th>
      <th scope="col">Email</th>
      <th scope="col">Primary Contact</th>
      <th scope="col">Salary</th>
      <th scope="col">Department</th>
      <th scope="col">DOB</th>
       <th scope="col">Joining Date</th>
      <th scope="col">Address</th>
      <th scope="col">DELETE</th>
      <th scope="col">UPDATE</th>
     
      
    </tr>
  </thead>
  <tbody>
  <%
  List<EmployeeModel> list=empService.getAllEmployees();
  int count=0;
  for(EmployeeModel empRepo:list){
	 
	  %>
	   <tr>
      <th scope="row"><%=++count %></th>
      <td><%= empRepo.getName() %></td>
       <td><%= empRepo.getEmail() %></td>
        <td><%= empRepo.getPrimary_contact() %></td>
         <td><%= empRepo.getSalary() %></td>
         <td><%= empRepo.getDepartment() %></td>
          <td><%= empRepo.getDob() %></td>
            <td><%= empRepo.getJoin_date() %></td>
             <td><%= empRepo.getAddress() %></td>
             <td><a href='del?employeeid=<%= empRepo.getId() %>'>DELETE</a></td>
            <td><a href='updemployee?employeeid=<%= empRepo.getId() %>&ename=<%= empRepo.getName()%>&eemail=<%= empRepo.getEmail()%>&eprimary_contact=<%= empRepo.getPrimary_contact()%>&esecondary_contact=<%=empRepo.getSalary()%>&edepartment=<%=empRepo.getDepartment()%>&edob=<%=empRepo.getDob()%>&join_date=<%=empRepo.getJoin_date()%>&eaddress=<%=empRepo.getAddress()%>'>UPDATE</a></td>
    
      
    </tr>
	  
	  <% 
  }
  %>
  </tbody>
</table>
		  
	  </div>
   </div>
</div>

</body>
</html>