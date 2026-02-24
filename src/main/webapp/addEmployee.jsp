<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Employee</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center mb-4">Add New Employee</h2>

    <form action="addEmployee" method="post" class="mx-auto" style="max-width:500px;">
        <div class="mb-3">
            <label for="name" class="form-label">Name:</label>
            <input type="text" class="form-control" name="name" id="name" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email:</label>
            <input type="email" class="form-control" name="email" id="email" required>
        </div>

        <div class="mb-3">
            <label for="department" class="form-label">Department:</label>
            <input type="text" class="form-control" name="department" id="department" required>
        </div>

        <div class="mb-3">
            <label for="salary" class="form-label">Salary:</label>
            <input type="number" step="0.01" class="form-control" name="salary" id="salary" required>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-success">Add Employee</button>
            <a href="viewEmployee" class="btn btn-primary">View Employees</a>
        </div>
    </form>
</div>
</body>
</html>