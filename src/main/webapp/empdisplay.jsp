<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Employee, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Display Employees | EMS</title>

  <!-- Bootstrap 5 -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
  <!-- Custom CSS -->
  <link rel="stylesheet" href="css/style.css">

  <style>
    /* ── Confirmation Modal Styles ── */
    .modal-header.edit-header  { background: #ffc107; color: #000; }
    .modal-header.delete-header { background: #dc3545; color: #fff; }
    .emp-detail-table td:first-child { font-weight: 600; width: 140px; color: #555; }
    .emp-detail-table td { padding: 6px 10px; }
    .emp-detail-table tr:nth-child(even) { background: #f8f9fa; }
  </style>
</head>

<body>

<!-- ═══════════════════════════ NAVBAR ═══════════════════════════ -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold" href="index.jsp">
      <i class="fa fa-users"></i> EMS
    </a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="empadd.jsp">Add</a></li>
        <li class="nav-item"><a class="nav-link" href="UpdateEmployee">Update</a></li>
        <li class="nav-item"><a class="nav-link" href="DeleteEmployee">Delete</a></li>
        <li class="nav-item"><a class="nav-link active" href="DisplayEmployeeServlet">View</a></li>
      </ul>
    </div>
  </div>
</nav>
<!-- ═══════════════════════════════════════════════════════════════ -->

<div class="container mt-4">

  <h2 class="mb-3"><i class="fa fa-list"></i> Display Employees</h2>

  <!-- ── Search Bar ── -->
  <div class="card mb-3 p-3">
    <form action="DisplayEmployeeServlet" method="get" class="row g-2 align-items-center">
      <div class="col-auto">
        <input type="number" name="empno" placeholder="Enter Empno (leave blank for all)"
               class="form-control" min="1">
      </div>
      <div class="col-auto">
        <button type="submit" class="btn btn-info">
          <i class="fa fa-search"></i> Search
        </button>
        <a href="DisplayEmployeeServlet" class="btn btn-secondary ms-1">
          <i class="fa fa-list"></i> View All
        </a>
      </div>
    </form>
  </div>

  <!-- ── Live Filter ── -->
  <div class="mb-3">
    <input type="text" id="liveSearch" class="form-control"
           placeholder="&#128269;  Type to filter employees by name, ID, gender...">
  </div>

  <%
    List<Employee> employees = (List<Employee>) request.getAttribute("employees");
    if (employees != null && !employees.isEmpty()) {
  %>

  <!-- ── Bulk Delete Form ── -->
  <form action="DeleteMultipleServlet" method="post"
        onsubmit="return confirmBulkDelete()">

    <div class="mb-2">
      <button type="submit" class="btn btn-danger btn-sm">
        <i class="fa fa-trash"></i> Delete Selected
      </button>
      <span class="ms-2 text-muted small" id="selectedCount">0 selected</span>
    </div>

    <div class="table-responsive">
      <table id="empTable" class="table table-bordered table-hover align-middle">
        <thead class="table-dark">
          <tr>
            <th><input type="checkbox" id="selectAllCb" onclick="selectAll(this)"
                       title="Select All"></th>
            <th>#</th>
            <th>Emp No</th>
            <th>Name</th>
            <th>Date of Joining</th>
            <th>Gender</th>
            <th>Basic Salary (&#8377;)</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <% int sno = 1;
             for (Employee e : employees) { %>
          <tr>
            <td>
              <input type="checkbox" name="empIds"
                     value="<%= e.getEmpno() %>"
                     onchange="updateCount()">
            </td>
            <td><%= sno++ %></td>
            <td><strong><%= e.getEmpno() %></strong></td>
            <td><%= e.getEmpName() %></td>
            <td><%= e.getDoj() %></td>
            <td><%= e.getGender() %></td>
            <td>&#8377;<%= String.format("%,.2f", e.getBsalary()) %></td>
            <td>
              <!-- ✏️ EDIT — shows full details popup -->
              <button type="button" class="btn btn-warning btn-sm"
                onclick="showEditConfirm(
                  '<%= e.getEmpno() %>',
                  '<%= e.getEmpName() %>',
                  '<%= e.getDoj() %>',
                  '<%= e.getGender() %>',
                  '<%= String.format("%.2f", e.getBsalary()) %>'
                )">
                <i class="fa fa-edit"></i> Edit
              </button>

              <!-- 🗑️ DELETE — shows full details popup -->
              <button type="button" class="btn btn-danger btn-sm"
                onclick="showDeleteConfirm(
                  '<%= e.getEmpno() %>',
                  '<%= e.getEmpName() %>',
                  '<%= e.getDoj() %>',
                  '<%= e.getGender() %>',
                  '<%= String.format("%.2f", e.getBsalary()) %>'
                )">
                <i class="fa fa-trash"></i> Delete
              </button>
            </td>
          </tr>
          <% } %>
        </tbody>
      </table>
    </div>

  </form>

  <% } else { %>
    <div class="alert alert-info">
      <i class="fa fa-info-circle"></i> No employee records found.
      <a href="empadd.jsp">Add the first employee</a>.
    </div>
  <% } %>

</div><!-- /container -->


<!-- ════════════ EDIT CONFIRMATION MODAL ════════════ -->
<div class="modal fade" id="editModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header edit-header">
        <h5 class="modal-title">
          <i class="fa fa-edit"></i>&nbsp; Edit Employee Details
        </h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body">
        <p class="text-muted mb-3">You are about to <strong>edit</strong> the following employee:</p>
        <table class="table table-sm emp-detail-table border rounded">
          <tr><td>Emp No</td>    <td id="edit_empno"></td></tr>
          <tr><td>Name</td>     <td id="edit_name"></td></tr>
          <tr><td>Joined</td>   <td id="edit_doj"></td></tr>
          <tr><td>Gender</td>   <td id="edit_gender"></td></tr>
          <tr><td>Basic Salary</td><td id="edit_salary"></td></tr>
        </table>
        <p class="text-warning mt-2 mb-0">
          <i class="fa fa-info-circle"></i> Click <strong>Proceed to Edit</strong> to open the update form.
        </p>
      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
          <i class="fa fa-times"></i> Cancel
        </button>
        <a id="editProceedBtn" href="#" class="btn btn-warning">
          <i class="fa fa-edit"></i> Proceed to Edit
        </a>
      </div>

    </div>
  </div>
</div>


<!-- ════════════ DELETE CONFIRMATION MODAL ════════════ -->
<div class="modal fade" id="deleteModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header delete-header">
        <h5 class="modal-title">
          <i class="fa fa-trash"></i>&nbsp; Confirm Delete Employee
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body">
        <p class="text-muted mb-3">
          You are about to <strong class="text-danger">permanently delete</strong> the following employee:
        </p>
        <table class="table table-sm emp-detail-table border rounded">
          <tr><td>Emp No</td>    <td id="del_empno"></td></tr>
          <tr><td>Name</td>     <td id="del_name"></td></tr>
          <tr><td>Joined</td>   <td id="del_doj"></td></tr>
          <tr><td>Gender</td>   <td id="del_gender"></td></tr>
          <tr><td>Basic Salary</td><td id="del_salary"></td></tr>
        </table>
        <div class="alert alert-danger py-2 mb-0">
          <i class="fa fa-exclamation-triangle"></i>
          <strong>Warning:</strong> This action <u>cannot be undone!</u>
        </div>
      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
          <i class="fa fa-times"></i> Cancel
        </button>
        <a id="deleteProceedBtn" href="#" class="btn btn-danger">
          <i class="fa fa-trash"></i> Yes, Delete
        </a>
      </div>

    </div>
  </div>
</div>


<!-- Footer -->
<footer class="text-center text-muted py-3 mt-4 border-top">
  &copy; 2026 Employee Salary Management &mdash; Muhammed Faisal | 4AL24CS128
</footer>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
/* ── Edit Confirmation ── */
function showEditConfirm(empno, name, doj, gender, salary) {
  document.getElementById('edit_empno').textContent  = empno;
  document.getElementById('edit_name').textContent   = name;
  document.getElementById('edit_doj').textContent    = doj;
  document.getElementById('edit_gender').textContent = gender;
  document.getElementById('edit_salary').textContent = '₹' + parseFloat(salary).toLocaleString('en-IN', {minimumFractionDigits: 2});
  document.getElementById('editProceedBtn').href = 'UpdateEmployee?empno=' + empno;
  new bootstrap.Modal(document.getElementById('editModal')).show();
}

/* ── Delete Confirmation ── */
function showDeleteConfirm(empno, name, doj, gender, salary) {
  document.getElementById('del_empno').textContent  = empno;
  document.getElementById('del_name').textContent   = name;
  document.getElementById('del_doj').textContent    = doj;
  document.getElementById('del_gender').textContent = gender;
  document.getElementById('del_salary').textContent = '₹' + parseFloat(salary).toLocaleString('en-IN', {minimumFractionDigits: 2});
  document.getElementById('deleteProceedBtn').href = 'DeleteEmployee?empno=' + empno;
  new bootstrap.Modal(document.getElementById('deleteModal')).show();
}

/* ── Select All Checkboxes ── */
function selectAll(source) {
  document.querySelectorAll('input[name="empIds"]').forEach(cb => {
    cb.checked = source.checked;
  });
  updateCount();
}

/* ── Selected Count Badge ── */
function updateCount() {
  const count = document.querySelectorAll('input[name="empIds"]:checked').length;
  document.getElementById('selectedCount').textContent = count + ' selected';
  document.getElementById('selectAllCb').checked =
    count === document.querySelectorAll('input[name="empIds"]').length;
}

/* ── Bulk Delete Confirm ── */
function confirmBulkDelete() {
  const count = document.querySelectorAll('input[name="empIds"]:checked').length;
  if (count === 0) { alert('Please select at least one employee to delete.'); return false; }
  return confirm('⚠️ Are you sure you want to DELETE ' + count + ' selected employee(s)?\nThis action CANNOT be undone!');
}

/* ── Live Search / Filter ── */
document.getElementById('liveSearch').addEventListener('keyup', function () {
  const value = this.value.toLowerCase();
  document.querySelectorAll('#empTable tbody tr').forEach(function (row) {
    row.style.display = row.innerText.toLowerCase().includes(value) ? '' : 'none';
  });
});
</script>

</body>
</html>
