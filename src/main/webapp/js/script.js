function deleteEmp(id) {
  if(confirm("Delete employee?")) {
    fetch("DeleteEmployee?id=" + id)
      .then(res => res.text())
      .then(data => {
        if(data === "success") {
          alert("Deleted successfully");
          location.reload();
        }
      });
  }
}
function selectAll(source) {
  document.querySelectorAll('input[name="empIds"]').forEach(cb => {
    cb.checked = source.checked;
  });
}

window.onload = function () {

  var searchInput = document.getElementById("search");

  console.log("Search loaded:", searchInput); // debug

  if (searchInput) {
    searchInput.addEventListener("keyup", function () {

      var value = this.value.toLowerCase();

      var rows = document.querySelectorAll("#empTable tbody tr");

      rows.forEach(function (row) {
        var text = row.innerText.toLowerCase();

        if (text.includes(value)) {
          row.style.display = "";
        } else {
          row.style.display = "none";
        }
      });

    });
  }

};
console.log("Search JS Loaded");