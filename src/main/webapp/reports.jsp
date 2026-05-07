<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
<<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold" href="index.jsp">
      <i class="fa fa-users"></i> EMS
    </a>

    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="empadd.jsp">Add</a></li>
        <li class="nav-item"><a class="nav-link" href="empupdate.jsp">Update</a></li>
        <li class="nav-item"><a class="nav-link" href="empdelete.jsp">Delete</a></li>
        <li class="nav-item"><a class="nav-link" href="DisplayEmployeeServlet">View</a></li>
      </ul>
    </div>
  </div>
</nav>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Reports | EmpSalary</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="includes/navbar.jsp"/>
<div class="page-wrapper">
  <h1 class="page-title">&#128202; Reports</h1>
  <div class="card">
    <p>Choose a report to generate:</p>
    <div class="dashboard-grid" style="margin-top:1rem;">
      <a class="dash-card" href="report_form.jsp?type=byLetter" style="border-top-color:#2980b9;">
        <div class="icon">&#127250;</div>
        <h3>By Name Letter</h3>
        <p>Employees whose name starts with a letter</p>
      </a>
      <a class="dash-card" href="report_form.jsp?type=byYears" style="border-top-color:#27ae60;">
        <div class="icon">&#128336;</div>
        <h3>By Years of Service</h3>
        <p>Employees with N or more years</p>
      </a>
      <a class="dash-card" href="report_form.jsp?type=bySalary" style="border-top-color:#f0a500;">
        <div class="icon">&#128181;</div>
        <h3>By Salary</h3>
        <p>Employees earning above a threshold</p>
      </a>
    </div>
  </div>
</div>
<footer>&copy; 2026 Employee Salary Management &mdash; Muhammed Faisal | 4AL24CS128</footer>
</body>
</html>
