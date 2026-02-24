<%@ page import="java.util.List" %>
<%@ page import="com.ems.model.Employee" %>
<%
    List<Employee> employees = (List<Employee>) request.getAttribute("employees");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center mb-4">Employee List</h2>
    <div class="text-center mb-3">
        <a href="addEmployee.jsp" class="btn btn-success">Add New Employee</a>
    </div>

    <table class="table table-striped table-bordered">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Department</th>
                <th>Salary</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <% for (Employee emp : employees) { %>
            <tr>
                <td><%= emp.getId() %></td>
                <td><%= emp.getName() %></td>
                <td><%= emp.getEmail() %></td>
                <td><%= emp.getDepartment() %></td>
                <td><%= emp.getSalary() %></td>
                <td>
                    <a href="editEmployee?id=<%= emp.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                    <a href="deleteEmployee?id=<%= emp.getId() %>" class="btn btn-danger btn-sm">Delete</a>
                </td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>