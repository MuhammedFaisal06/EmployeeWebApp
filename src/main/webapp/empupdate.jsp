<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Employee" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Update Employee | EMS</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold" href="index.jsp"><i class="fa fa-users"></i> EMS</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="empadd.jsp">Add</a></li>
        <li class="nav-item"><a class="nav-link active" href="UpdateEmployee">Update</a></li>
        <li class="nav-item"><a class="nav-link" href="DeleteEmployee">Delete</a></li>
        <li class="nav-item"><a class="nav-link" href="DisplayEmployeeServlet">View</a></li>
      </ul>
    </div>
  </div>
</nav>

<div class="container mt-4">
  <h2 class="mb-3"><i class="fa fa-edit"></i> Update Employee</h2>

  <%-- Session messages --%>
  <%
    String msg     = (String) session.getAttribute("msg");
    String msgType = (String) session.getAttribute("msgType");
    if (msg != null) {
        session.removeAttribute("msg");
        session.removeAttribute("msgType");
  %>
    <div class="alert alert-<%= "success".equals(msgType) ? "success" : "danger" %>">
      <%= msg %>
    </div>
  <% } %>

  <%-- Step 1: Search --%>
  <div class="card p-3 mb-3">
    <h5 class="mb-3">Step 1 — Search Employee by ID</h5>
    <form action="UpdateEmployee" method="get" class="row g-2 align-items-center">
      <div class="col-auto">
        <input type="number" name="empno" placeholder="Enter Employee Number"
               class="form-control" min="1" required>
      </div>
      <div class="col-auto">
        <button type="submit" class="btn btn-info">
          <i class="fa fa-search"></i> Search
        </button>
      </div>
    </form>

    <% String searchError = (String) request.getAttribute("searchError");
       if (searchError != null) { %>
      <div class="alert alert-danger mt-2"><%= searchError %></div>
    <% } %>
  </div>

  <%-- Step 2: Edit Form --%>
  <%
    Employee emp = (Employee) request.getAttribute("employee");
    if (emp != null) {
  %>

  <%-- Current Details Card --%>
  <div class="card p-3 mb-3 border-warning">
    <h5 class="text-warning mb-3"><i class="fa fa-info-circle"></i> Current Employee Details</h5>
    <table class="table table-bordered table-sm">
      <thead class="table-dark">
        <tr>
          <th>Emp No</th><th>Name</th><th>Date of Joining</th><th>Gender</th><th>Basic Salary</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td><strong><%= emp.getEmpno() %></strong></td>
          <td><%= emp.getEmpName() %></td>
          <td><%= emp.getDoj() %></td>
          <td><%= emp.getGender() %></td>
          <td>&#8377;<%= String.format("%,.2f", emp.getBsalary()) %></td>
        </tr>
      </tbody>
    </table>
  </div>

  <%-- Edit Form --%>
  <div class="card p-3">
    <h5 class="mb-3">Step 2 — Edit Details</h5>
    <form action="UpdateEmployee" method="post" onsubmit="return validateUpdateForm()">
      <input type="hidden" name="empno" value="<%= emp.getEmpno() %>">

      <div class="row g-3">
        <div class="col-md-6">
          <label class="form-label">Employee Number</label>
          <input type="text" class="form-control" value="<%= emp.getEmpno() %>" disabled>
        </div>
        <div class="col-md-6">
          <label class="form-label">Employee Name *</label>
          <input type="text" id="empName" name="empName" class="form-control"
                 value="<%= emp.getEmpName() %>" required maxlength="100">
        </div>
        <div class="col-md-6">
          <label class="form-label">Date of Joining *</label>
          <input type="date" id="doj" name="doj" class="form-control"
                 value="<%= emp.getDoj() %>" required>
        </div>
        <div class="col-md-6">
          <label class="form-label">Gender *</label>
          <select id="gender" name="gender" class="form-select" required>
            <option value="Male"   <%= "Male".equals(emp.getGender())   ? "selected" : "" %>>Male</option>
            <option value="Female" <%= "Female".equals(emp.getGender()) ? "selected" : "" %>>Female</option>
            <option value="Other"  <%= "Other".equals(emp.getGender())  ? "selected" : "" %>>Other</option>
          </select>
        </div>
        <div class="col-md-6">
          <label class="form-label">Basic Salary (&#8377;) *</label>
          <input type="number" id="bsalary" name="bsalary" class="form-control"
                 value="<%= emp.getBsalary() %>" required min="0" step="0.01">
        </div>
        <div class="col-md-6 d-flex align-items-end">
          <button type="submit" class="btn btn-warning w-100">
            <i class="fa fa-save"></i> Update Employee
          </button>
        </div>
      </div>

    </form>
  </div>
  <% } %>
</div>

<footer class="text-center text-muted py-3 mt-4 border-top">
  &copy; 2026 Employee Salary Management &mdash; Muhammed Faisal | 4AL24CS128
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function validateUpdateForm() {
  const empName = document.getElementById('empName').value.trim();
  const doj     = document.getElementById('doj').value;
  const bsalary = document.getElementById('bsalary').value.trim();
  const gender  = document.getElementById('gender').value;

  if (!empName || !doj || !bsalary) {
    alert('All fields are required.'); return false;
  }
  if (!/^[A-Za-z\s]+$/.test(empName)) {
    alert('Name should contain only letters.'); return false;
  }
  if (parseFloat(bsalary) < 0) {
    alert('Salary cannot be negative.'); return false;
  }

  return confirm(
    "✏️ CONFIRM UPDATE\n" +
    "─────────────────────────\n" +
    "Emp No     : " + document.querySelector('input[name=empno]').value + "\n" +
    "Name       : " + empName + "\n" +
    "Joined     : " + doj + "\n" +
    "Gender     : " + gender + "\n" +
    "Basic Sal  : ₹" + parseFloat(bsalary).toLocaleString('en-IN', {minimumFractionDigits:2}) + "\n" +
    "─────────────────────────\n" +
    "Do you want to save these changes?"
  );
}
</script>
</body>
</html>