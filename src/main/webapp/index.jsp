<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Salary Management</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<!-- ✅ Navbar (ONLY ONCE) -->
<jsp:include page="includes/navbar.jsp"/>

<!-- ✅ Dashboard Content -->
<div class="container mt-5">

    <h1 class="mb-4">Dashboard</h1>

    <p class="mb-4">
        Welcome to the <strong>Employee Salary Management System</strong>.
        Use the modules below to manage employee records and generate reports.
    </p>

    <div class="row g-4">

        <!-- Add Employee -->
        <div class="col-md-4">
            <a href="empadd.jsp" class="btn btn-success w-100 p-4">
                <i class="fa fa-user-plus"></i><br><br>
                Add Employee
            </a>
        </div>

        <!-- Update Employee -->
        <div class="col-md-4">
            <a href="empupdate.jsp" class="btn btn-warning w-100 p-4">
                <i class="fa fa-edit"></i><br><br>
                Update Employee
            </a>
        </div>

        <!-- Delete Employee -->
        <div class="col-md-4">
            <a href="empdelete.jsp" class="btn btn-danger w-100 p-4">
                <i class="fa fa-trash"></i><br><br>
                Delete Employee
            </a>
        </div>

        <!-- View Employees (FIXED) -->
        <div class="col-md-4">
            <a href="DisplayEmployeeServlet" class="btn btn-primary w-100 p-4">
                <i class="fa fa-table"></i><br><br>
                View Employees
            </a>
        </div>

        <!-- Reports -->
        <div class="col-md-4">
            <a href="report_form.jsp" class="btn btn-info w-100 p-4">
                <i class="fa fa-chart-bar"></i><br><br>
                Reports
            </a>
        </div>

    </div>

    <!-- Assignment Info -->
    <div class="card mt-5 text-white p-3" style="background: linear-gradient(135deg,#1a3c6e 0%,#2a5298 100%);">
        <h5>Assignment Info</h5>
        <p class="mb-0">
            <strong>Student:</strong> Muhammed Faisal |
            <strong>USN:</strong> 4AL24CS128 |
            <strong>Section:</strong> IV Sem CSE-C
        </p>
    </div>

</div>

<!-- ✅ Footer -->
<jsp:include page="includes/footer.jsp"/>

</body>
</html>