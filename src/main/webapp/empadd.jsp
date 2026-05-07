<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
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
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Add Employee | EmpSalary</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<jsp:include page="includes/navbar.jsp"/>

<div class="page-wrapper">
  <h1 class="page-title">&#10133; Add Employee</h1>

  <%-- Session messages --%>
  <%
    String msg     = (String) session.getAttribute("msg");
    String msgType = (String) session.getAttribute("msgType");
    if (msg != null) {
        session.removeAttribute("msg");
        session.removeAttribute("msgType");
  %>
    <div class="alert alert-<%= "success".equals(msgType) ? "success" : "error" %>">
      <%= msg %>
    </div>
  <% } %>

  <div class="card">
    <form action="AddEmployee" method="post" onsubmit="return validateForm()">

      <div class="form-row">
        <div class="form-group">
          <label for="empno">Employee Number *</label>
          <input type="number" id="empno" name="empno" placeholder="e.g. 101" required min="1">
        </div>
        <div class="form-group">
          <label for="empName">Employee Name *</label>
          <input type="text" id="empName" name="empName" placeholder="Full name" required maxlength="100">
        </div>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label for="doj">Date of Joining *</label>
          <input type="date" id="doj" name="doj" required>
        </div>
        <div class="form-group">
          <label for="gender">Gender *</label>
          <select id="gender" name="gender" required>
            <option value="">-- Select --</option>
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Other">Other</option>
          </select>
        </div>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label for="bsalary">Basic Salary (₹) *</label>
          <input type="number" id="bsalary" name="bsalary" placeholder="e.g. 35000.00"
                 required min="0" step="0.01">
        </div>
        <div class="form-group" style="display:flex;align-items:flex-end;">
          <button type="submit" class="btn btn-primary" style="width:100%;">&#128190; Save Employee</button>
        </div>
      </div>

    </form>
  </div>
</div>

<footer>&copy; 2026 Employee Salary Management &mdash; Muhammed Faisal | 4AL24CS128</footer>

<script>
function validateForm() {
  const empno   = document.getElementById('empno').value.trim();
  const empName = document.getElementById('empName').value.trim();
  const doj     = document.getElementById('doj').value;
  const bsalary = document.getElementById('bsalary').value.trim();

  if (!empno || !empName || !doj || !bsalary) {
    alert('All fields are required.');
    return false;
  }
  if (isNaN(empno) || parseInt(empno) <= 0) {
    alert('Employee number must be a positive integer.');
    return false;
  }
  if (!/^[A-Za-z\s]+$/.test(empName)) {
    alert('Employee name should contain only letters and spaces.');
    return false;
  }
  if (parseFloat(bsalary) < 0) {
    alert('Basic salary cannot be negative.');
    return false;
  }
  const today = new Date().toISOString().split('T')[0];
  if (doj > today) {
    alert('Date of Joining cannot be a future date.');
    return false;
  }
  return true;
}
</script>
</body>
</html>
