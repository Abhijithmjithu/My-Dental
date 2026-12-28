
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/admin/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Prescriptions | MY DENTAL</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/admin/prescriptions.css">
</head>

<body>

    <%@ include file="../includes/admin/navbar.jsp"%>

    <div class="app-layout">

        <%@ include file="../includes/admin/sidebar.jsp"%>

        <main class="app-main">

            <!-- Page Header -->
            <div class="page-header">
                <div>
                    <h2>Prescriptions</h2>
                    <p class="page-subtitle">View patient medicine prescriptions.</p>
                </div>
            </div>

            <!-- Messages -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    ${successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ${errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Summary Cards -->
            <div class="prescription-summary">

                <div class="prescription-summary-card">
                    <div class="prescription-summary-icon">
                        <i class="bi bi-prescription2"></i>
                    </div>
                    <div>
                        <p>Total Prescriptions</p>
                        <h3>${totalPrescriptions}</h3>
                    </div>
                </div>

                <div class="prescription-summary-card">
                    <div class="prescription-summary-icon medicine-icon">
                        <i class="bi bi-capsule"></i>
                    </div>
                    <div>
                        <p>Different Medicines</p>
                        <h3>${totalMedicines}</h3>
                    </div>
                </div>

                <div class="prescription-summary-card">
                    <div class="prescription-summary-icon doctor-icon">
                        <i class="bi bi-person-badge"></i>
                    </div>
                    <div>
                        <p>Prescribing Doctors</p>
                        <h3>${prescribingDoctors}</h3>
                    </div>
                </div>

            </div>

            <!-- Prescription List -->
            <div class="card prescription-list-card">

                <div class="card-header prescription-card-header">

                    <div>
                        <h5>Prescription Records</h5>
                        <p>View prescribed medicines and instructions</p>
                    </div>

                    <div class="prescription-filters">

                        <div class="prescription-search">
                            <i class="bi bi-search"></i>
                            <input type="text" id="prescriptionSearch"
                                class="form-control"
                                placeholder="Search prescriptions...">
                        </div>

                        <select class="form-select" id="doctorFilter">
                            <option value="">All Doctors</option>

                            <c:forEach var="doctor" items="${doctors}">
                                <option value="${doctor.doctorName}">
                                    <c:out value="${doctor.doctorName}"/>
                                </option>
                            </c:forEach>
                        </select>

                    </div>

                </div>

                <div class="card-body">

                    <div class="table-responsive">

                        <table class="table align-middle prescription-table"
                            id="prescriptionsTable">

                            <thead>
                                <tr>
                                    <th>Patient</th>
                                    <th>Doctor</th>
                                    <th>Date</th>
                                    <th>Medicine</th>
                                    <th>Dosage</th>
                                    <th>Frequency</th>
                                    <th>Duration</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="prescription" items="${prescriptions}">

                                    <tr>

                                        <td>
                                            <strong>
                                                <c:out value="${prescription.consultation.patient.patientName}"/>
                                            </strong>
                                        </td>

                                        <td>
                                            <c:out value="${prescription.consultation.doctor.doctorName}"/>
                                        </td>

                                        <td>
                                            <c:out value="${prescription.prescriptionDate}"/>
                                        </td>

                                        <td>
                                            <c:out value="${prescription.medicineName}"/>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty prescription.dosage}">
                                                    <c:out value="${prescription.dosage}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty prescription.frequency}">
                                                    <c:out value="${prescription.frequency}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty prescription.duration}">
                                                    <c:out value="${prescription.duration}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <button type="button"
                                                class="action-btn view-btn"
                                                title="View"
                                                data-bs-toggle="modal"
                                                data-bs-target="#viewPrescriptionModal"
                                                data-patient="<c:out value='${prescription.consultation.patient.patientName}'/>"
                                                data-doctor="<c:out value='${prescription.consultation.doctor.doctorName}'/>"
                                                data-date="<c:out value='${prescription.prescriptionDate}'/>"
                                                data-medicine="<c:out value='${prescription.medicineName}'/>"
                                                data-dosage="<c:out value='${prescription.dosage}'/>"
                                                data-frequency="<c:out value='${prescription.frequency}'/>"
                                                data-duration="<c:out value='${prescription.duration}'/>"
                                                data-instructions="<c:out value='${prescription.medicineInstructions}'/>">

                                                <i class="bi bi-eye"></i>
                                            </button>
                                        </td>

                                    </tr>

                                </c:forEach>

                                <c:if test="${empty prescriptions}">
                                    <tr>
                                        <td colspan="8" class="text-center py-4">
                                            No prescriptions found.
                                        </td>
                                    </tr>
                                </c:if>

                            </tbody>

                        </table>

                    </div>

                    <div id="noRecords" class="text-center py-4"
                        style="display: none;">
                        <i class="bi bi-search fs-3 text-muted"></i>
                        <p class="text-muted mt-2 mb-0">
                            No prescriptions found.
                        </p>
                    </div>

                    <div class="prescription-table-footer">
                        Showing ${totalPrescriptions} prescription records
                    </div>

                </div>
            </div>

            <%@ include file="../includes/footer.jsp"%>

        </main>

    </div>


    <!-- View Prescription Modal -->
    <div class="modal fade" id="viewPrescriptionModal" tabindex="-1"
        aria-labelledby="viewPrescriptionModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-dialog-centered">

            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="viewPrescriptionModalLabel">
                            Prescription Details
                        </h5>
                        <p class="modal-subtitle">
                            View prescribed medicine information.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <div class="mb-3">
                        <label class="form-label">Patient Name</label>
                        <p class="form-control" id="viewPatient"></p>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Prescribing Doctor</label>
                        <p class="form-control" id="viewDoctor"></p>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Prescription Date</label>
                        <p class="form-control" id="viewDate"></p>
                    </div>

                    <hr>

                    <div class="mb-3">
                        <label class="form-label">Medicine Name</label>
                        <p class="form-control" id="viewMedicine"></p>
                    </div>

                    <div class="row">

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Dosage</label>
                            <p class="form-control" id="viewDosage"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Frequency</label>
                            <p class="form-control" id="viewFrequency"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Duration</label>
                            <p class="form-control" id="viewDuration"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Medicine Instructions</label>
                            <p class="form-control" id="viewInstructions"></p>
                        </div>

                    </div>

                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary"
                        data-bs-dismiss="modal">Close</button>
                </div>

            </div>

        </div>

    </div>


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>

        // Search and filter prescriptions
        function filterPrescriptions() {

            const searchValue = document.getElementById("prescriptionSearch")
                .value.toLowerCase();

            const doctorValue = document.getElementById("doctorFilter")
                .value.toLowerCase();

            const rows = document.querySelectorAll("#prescriptionsTable tbody tr");

            let visibleCount = 0;

            rows.forEach(function(row) {

                const rowText = row.textContent.toLowerCase();
                const doctorCell = row.cells[1];
                const doctorName = doctorCell
                    ? doctorCell.textContent.trim().toLowerCase()
                    : "";

                const matchesSearch = rowText.includes(searchValue);

                const matchesDoctor = doctorValue === "" ||
                    doctorName === doctorValue;

                if (matchesSearch && matchesDoctor) {
                    row.style.display = "";
                    visibleCount++;
                } else {
                    row.style.display = "none";
                }

            });

            document.getElementById("noRecords").style.display =
                visibleCount === 0 ? "block" : "none";
        }

        document.getElementById("prescriptionSearch")
            .addEventListener("keyup", filterPrescriptions);

        document.getElementById("doctorFilter")
            .addEventListener("change", filterPrescriptions);


        // View prescription details
        document.getElementById("viewPrescriptionModal")
            .addEventListener("show.bs.modal", function(event) {

                const button = event.relatedTarget;

                document.getElementById("viewPatient").textContent =
                    button.dataset.patient || "—";

                document.getElementById("viewDoctor").textContent =
                    button.dataset.doctor || "—";

                document.getElementById("viewDate").textContent =
                    button.dataset.date || "—";

                document.getElementById("viewMedicine").textContent =
                    button.dataset.medicine || "—";

                document.getElementById("viewDosage").textContent =
                    button.dataset.dosage || "—";

                document.getElementById("viewFrequency").textContent =
                    button.dataset.frequency || "—";

                document.getElementById("viewDuration").textContent =
                    button.dataset.duration || "—";

                document.getElementById("viewInstructions").textContent =
                    button.dataset.instructions || "—";
            });


        // Sidebar toggle
        function toggleSidebar() {
            document.getElementById("appSidebar").classList.toggle("show");
        }

    </script>

</body>
</html>
