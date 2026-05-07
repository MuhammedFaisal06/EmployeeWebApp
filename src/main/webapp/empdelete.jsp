<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Employee" %>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Delete Employee | EMS</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<link
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
rel="stylesheet">

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">

    <div class="container-fluid">

        <a class="navbar-brand fw-bold" href="index.jsp">
            <i class="fa fa-users"></i> EMS
        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="index.jsp">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="empadd.jsp">Add</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="UpdateEmployee">Update</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active" href="DeleteEmployee">Delete</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="DisplayEmployeeServlet">View</a>
                </li>

            </ul>

        </div>

    </div>

</nav>

<!-- MAIN CONTAINER -->

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-10">

            <div class="card shadow-lg border-0">

                <div class="card-body p-4">

                    <h2 class="text-center text-danger mb-4">

                        <i class="fa fa-trash"></i>
                        Delete Employee

                    </h2>

                    <!-- SESSION MESSAGE -->

                    <%
                        String msg =
                                (String) session.getAttribute("msg");

                        String msgType =
                                (String) session.getAttribute("msgType");

                        if(msg != null){
                    %>

                    <div class="alert alert-<%= "success".equals(msgType) ? "success" : "danger" %>">

                        <%= msg %>

                    </div>

                    <%
                            session.removeAttribute("msg");
                            session.removeAttribute("msgType");
                        }
                    %>

                    <!-- SEARCH FORM -->

                    <div class="card p-3 mb-4 bg-light">

                        <h5 class="mb-3">

                            <i class="fa fa-search"></i>
                            Search Employee

                        </h5>

                        <form action="DeleteEmployee"
                              method="get">

                            <div class="row">

                                <div class="col-md-8 mb-2">

                                    <input type="number"
                                           name="empno"
                                           class="form-control"
                                           placeholder="Enter Employee Number"
                                           required
                                           min="1">

                                </div>

                                <div class="col-md-4 mb-2">

                                    <button type="submit"
                                            class="btn btn-info w-100">

                                        <i class="fa fa-search"></i>
                                        Search

                                    </button>

                                </div>

                            </div>

                        </form>

                        <!-- SEARCH ERROR -->

                        <%
                            String searchError =
                                    (String) request.getAttribute("searchError");

                            if(searchError != null){
                        %>

                        <div class="alert alert-danger mt-3">

                            <%= searchError %>

                        </div>

                        <%
                            }
                        %>

                    </div>

                    <!-- EMPLOYEE DETAILS -->

                    <%
                        Employee emp =
                                (Employee) request.getAttribute("employee");

                        if(emp != null){
                    %>

                    <div class="card border-danger">

                        <div class="card-header bg-danger text-white">

                            <h5>

                                <i class="fa fa-exclamation-triangle"></i>
                                Confirm Employee Deletion

                            </h5>

                        </div>

                        <div class="card-body">

                            <table class="table table-bordered table-hover">

                                <thead class="table-dark">

                                    <tr>

                                        <th>Emp No</th>
                                        <th>Name</th>
                                        <th>Date of Joining</th>
                                        <th>Gender</th>
                                        <th>Basic Salary</th>

                                    </tr>

                                </thead>

                                <tbody>

                                    <tr>

                                        <td>
                                            <%= emp.getEmpno() %>
                                        </td>

                                        <td>
                                            <%= emp.getEmpName() %>
                                        </td>

                                        <td>
                                            <%= emp.getDoj() %>
                                        </td>

                                        <td>
                                            <%= emp.getGender() %>
                                        </td>

                                        <td>
                                            ₹<%= String.format("%,.2f",
                                                    emp.getBsalary()) %>
                                        </td>

                                    </tr>

                                </tbody>

                            </table>

                            <div class="alert alert-warning">

                                <strong>Warning!</strong>
                                This action cannot be undone.

                            </div>

                            <!-- DELETE FORM -->

                            <form action="DeleteEmployee"
                                  method="post">

                                <input type="hidden"
                                       name="empno"
                                       value="<%= emp.getEmpno() %>">

                                <button type="submit"
                                        class="btn btn-danger"

                                        onclick="return confirmDelete(
                                        '<%= emp.getEmpno() %>',
                                        '<%= emp.getEmpName() %>',
                                        '<%= emp.getDoj() %>',
                                        '<%= emp.getGender() %>',
                                        '<%= emp.getBsalary() %>'
                                        )">

                                    <i class="fa fa-trash"></i>
                                    Delete Employee

                                </button>

                                <a href="DeleteEmployee"
                                   class="btn btn-secondary">

                                    Cancel

                                </a>

                            </form>

                        </div>

                    </div>

                    <%
                        }
                    %>

                </div>

            </div>

        </div>

    </div>

</div>

<!-- FOOTER -->

<footer class="text-center text-muted py-3 mt-5 border-top">

    &copy; 2026 Employee Salary Management
    | Muhammed Faisal | 4AL24CS128

</footer>

<script
src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js">
</script>

<!-- DELETE CONFIRMATION SCRIPT -->

<script>

function confirmDelete(empno, name, doj, gender, salary) {

    return confirm(

        "DELETE EMPLOYEE\n" +

        "================================\n\n" +

        "Employee Number : " + empno + "\n\n" +

        "Employee Name : " + name + "\n\n" +

        "Date of Joining : " + doj + "\n\n" +

        "Gender : " + gender + "\n\n" +

        "Basic Salary : ₹" + salary + "\n\n" +

        "================================\n\n" +

        "WARNING!\n" +

        "This employee record will be permanently deleted.\n\n" +

        "Do you want to continue?"

    );
}

</script>

</body>
</html>