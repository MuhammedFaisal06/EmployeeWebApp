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
  <title>Report Criteria | EmpSalary</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<jsp:include page="includes/navbar.jsp"/>

<div class="page-wrapper">
  <h1 class="page-title">&#128202; Generate Report</h1>

  <%
    String reportError = (String) session.getAttribute("reportError");
    if (reportError != null) {
        session.removeAttribute("reportError");
  %>
    <div class="alert alert-error"><%= reportError %></div>
  <% } %>

  <div class="card">
    <form action="ReportCriteria" method="post" onsubmit="return validateReport()">

      <div class="form-group">
        <label for="reportType">Report Type *</label>
        <select id="reportType" name="reportType" required onchange="updateLabel()">
          <option value="">-- Select Report --</option>
          <option value="byLetter"  <%= "byLetter".equals(request.getParameter("type"))  ? "selected":"" %>>Employees by Name Starting Letter</option>
          <option value="byYears"   <%= "byYears".equals(request.getParameter("type"))   ? "selected":"" %>>Employees with N or More Years of Service</option>
          <option value="bySalary"  <%= "bySalary".equals(request.getParameter("type"))  ? "selected":"" %>>Employees Earning More Than a Salary</option>
        </select>
      </div>

      <div class="form-group">
        <label for="param" id="paramLabel">Parameter *</label>
        <input type="text" id="param" name="param" placeholder="Select report type first" required>
        <p id="paramHint" style="font-size:.8rem;color:#888;margin-top:.3rem;"></p>
      </div>

      <button type="submit" class="btn btn-primary">&#9654;&#65039; Generate Report</button>
      &nbsp;
      <a href="reports.jsp" class="btn btn-secondary">&#8592; Back</a>

    </form>
  </div>
</div>

<footer>&copy; 2026 Employee Salary Management &mdash; Muhammed Faisal | 4AL24CS128</footer>

<script>
const labels = {
  byLetter: { label: 'Starting Letter', placeholder: 'e.g. A', hint: 'Enter a single letter (A-Z)' },
  byYears:  { label: 'Minimum Years of Service', placeholder: 'e.g. 5', hint: 'Enter a positive integer' },
  bySalary: { label: 'Minimum Salary (₹)', placeholder: 'e.g. 30000', hint: 'Enter a numeric salary value' }
};

function updateLabel() {
  const type = document.getElementById('reportType').value;
  const info = labels[type];
  const lbl  = document.getElementById('paramLabel');
  const inp  = document.getElementById('param');
  const hint = document.getElementById('paramHint');
  if (info) {
    lbl.textContent  = info.label + ' *';
    inp.placeholder  = info.placeholder;
    hint.textContent = info.hint;
  } else {
    lbl.textContent  = 'Parameter *';
    inp.placeholder  = 'Select report type first';
    hint.textContent = '';
  }
}

function validateReport() {
  const type  = document.getElementById('reportType').value;
  const param = document.getElementById('param').value.trim();
  if (!type)  { alert('Please select a report type.'); return false; }
  if (!param) { alert('Please enter the parameter value.'); return false; }
  if (type === 'byLetter' && !/^[A-Za-z]$/.test(param)) {
    alert('Please enter a single letter (A-Z).'); return false;
  }
  if (type === 'byYears' && (isNaN(param) || parseInt(param) < 0)) {
    alert('Please enter a valid positive integer for years.'); return false;
  }
  if (type === 'bySalary' && (isNaN(param) || parseFloat(param) < 0)) {
    alert('Please enter a valid positive salary value.'); return false;
  }
  return true;
}

// Pre-select if query param present
window.onload = updateLabel;
</script>
</body>
</html>
