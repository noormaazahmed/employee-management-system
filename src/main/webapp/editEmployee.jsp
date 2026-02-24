<%@ page import="com.ems.model.Employee" %>
<%
    Employee emp = (Employee) request.getAttribute("employee");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center mb-4">Edit Employee</h2>

    <form action="editEmployee" method="post" class="mx-auto" style="max-width:500px;">
        <input type="hidden" name="id" value="<%= emp.getId() %>">

        <div class="mb-3">
            <label for="name" class="form-label">Name:</label>
            <input type="text" class="form-control" name="name" id="name" value="<%= emp.getName() %>" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email:</label>
            <input type="email" class="form-control" name="email" id="email" value="<%= emp.getEmail() %>" required>
        </div>

        <div class="mb-3">
            <label for="department" class="form-label">Department:</label>
            <input type="text" class="form-control" name="department" id="department" value="<%= emp.getDepartment() %>" required>
        </div>

        <div class="mb-3">
            <label for="salary" class="form-label">Salary:</label>
            <input type="number" step="0.01" class="form-control" name="salary" id="salary" value="<%= emp.getSalary() %>" required>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-success">Update Employee</button>
            <a href="viewEmployee" class="btn btn-primary">Back to List</a>
        </div>
    </form>
</div>
</body>
</html>