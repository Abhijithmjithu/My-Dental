
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/doctor/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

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
    href="${pageContext.request.contextPath}/css/doctor/prescriptions.css">
</head>

<body>

<%@ include file="../includes/doctor/navbar.jsp" %>

<div class="app-layout">

    <%@ include file="../includes/doctor/sidebar.jsp" %>

    <main class="app-main">

        <!-- Page Header -->
        <div class="page-header">

            <div>
                <h2>Prescriptions</h2>
                <p class="page-subtitle">
                    Create and manage prescriptions for your patients.
                </p>
            </div>

            <button type="button" class="btn btn-primary"
                    data-bs-toggle="modal"
                    data-bs-target="#addPrescriptionModal">

                <i class="bi bi-plus-lg"></i> Add Prescription

            </button>

        </div>


        <!-- Messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show">
                <c:out value="${successMessage}" />
                <button type="button" class="btn-close"
                        data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show">
                <c:out value="${errorMessage}" />
                <button type="button" class="btn-close"
                        data-bs-dismiss="alert"></button>
            </div>
        </c:if>


        <!-- Summary Cards -->
        <div class="summary-grid">

            <div class="summary-card">

                <div class="summary-icon icon-total">
                    <i class="bi bi-prescription2"></i>
                </div>

                <div>
                    <p>Total Prescriptions</p>
                    <h3>
                        <c:out value="${totalPrescriptions != null ? totalPrescriptions : 0}" />
                    </h3>
                </div>

            </div>


            <div class="summary-card">

                <div class="summary-icon icon-patients">
                    <i class="bi bi-people"></i>
                </div>

                <div>
                    <p>Patients Prescribed</p>
                    <h3>
                        <c:out value="${patientsPrescribed != null ? patientsPrescribed : 0}" />
                    </h3>
                </div>

            </div>


            <div class="summary-card">

                <div class="summary-icon icon-medicines">
                    <i class="bi bi-capsule"></i>
                </div>

                <div>
                    <p>Different Medicines</p>
                    <h3>
                        <c:out value="${differentMedicines != null ? differentMedicines : 0}" />
                    </h3>
                </div>

            </div>

        </div>


        <!-- Prescription Records -->
        <div class="card prescription-card">

            <div class="card-header">
                <h5>
                    <i class="bi bi-prescription2"></i>
                    Prescription Records
                </h5>
            </div>


            <div class="card-body">

                <!-- Search and Date Filter -->
                <div class="filter-row">

                    <div class="search-box">
                        <i class="bi bi-search"></i>

                        <input type="text"
                               id="searchInput"
                               placeholder="Search patient or medicine...">
                    </div>


                    <div class="filter-group">

                        <input type="date"
                               id="dateFilter"
                               class="form-control">

                    </div>

                </div>


                <!-- Table -->
                <div class="table-responsive">

                    <table class="table prescription-table"
                           id="prescriptionTable">

                        <thead>
                            <tr>
                                <th>Patient</th>
                                <th>Consultation Date</th>
                                <th>Medicine</th>
                                <th>Dosage</th>
                                <th>Frequency</th>
                                <th>Duration</th>
                                <th>Instructions</th>
                                <th>Action</th>
                            </tr>
                        </thead>


                        <tbody>

                            <c:forEach var="prescription"
                                       items="${prescriptions}">

                                <tr data-date="${prescription.consultation.consultationDate}">

                                    <td>
                                        <strong>
                                            <c:out value="${prescription.consultation.patient.patientName}" />
                                        </strong>
                                    </td>


                                    <td>
                                        <c:out value="${prescription.consultation.consultationDate}" />
                                    </td>


                                    <td>
                                        <c:out value="${prescription.medicineName}" />
                                    </td>


                                    <td>
                                        <c:out value="${prescription.dosage != null ? prescription.dosage : '-'}" />
                                    </td>


                                    <td>
                                        <c:out value="${prescription.frequency != null ? prescription.frequency : '-'}" />
                                    </td>


                                    <td>
                                        <c:out value="${prescription.duration != null ? prescription.duration : '-'}" />
                                    </td>


                                    <td>
                                        <c:out value="${prescription.medicineInstructions != null ? prescription.medicineInstructions : '-'}" />
                                    </td>


                                    <td>

                                        <button type="button"
                                                class="btn btn-sm btn-secondary view-prescription-btn"

                                                data-bs-toggle="modal"
                                                data-bs-target="#viewPrescriptionModal"

                                                data-patient="<c:out value='${prescription.consultation.patient.patientName}'/>"

                                                data-date="<c:out value='${prescription.consultation.consultationDate}'/>"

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


                <div id="noRecords" class="empty-message"
                     style="display:none;">

                    <i class="bi bi-search"></i>
                    <p>No prescriptions found.</p>

                </div>

            </div>

        </div>


        <%@ include file="../includes/footer.jsp" %>

    </main>

</div>


<!-- Add Prescription Modal -->
<div class="modal fade" id="addPrescriptionModal"
     tabindex="-1"
     aria-labelledby="addPrescriptionModalLabel"
     aria-hidden="true">

    <div class="modal-dialog modal-lg modal-dialog-centered">

        <div class="modal-content">

            <form method="post"
                  action="${pageContext.request.contextPath}/doctor/prescriptions/save">

                <div class="modal-header">

                    <div>
                        <h5 class="modal-title"
                            id="addPrescriptionModalLabel">
                            Add Prescription
                        </h5>

                        <p class="modal-subtitle">
                            Enter the medicine details for the selected consultation.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                            data-bs-dismiss="modal"></button>

                </div>


                <div class="modal-body">

                    <!-- Consultation Details -->
                    <div class="form-section">

                        <h6 class="form-section-title">
                            Consultation Details
                        </h6>

                        <div class="row g-3">

                            <div class="col-12">

                                <label class="form-label">
                                    Consultation
                                    <span class="text-danger">*</span>
                                </label>

                                <select name="consultationId"
                                        id="consultationId"
                                        class="form-select"
                                        required>

                                    <option value="">
                                        Select Consultation
                                    </option>

                                    <c:forEach var="consultation"
                                               items="${availableConsultations}">

                                        <option value="${consultation.consultationId}">

                                            <c:out value="${consultation.patient.patientName}" />

                                            -
                                            <c:out value="${consultation.consultationDate}" />

                                            <c:if test="${not empty consultation.diagnosis}">
                                                -
                                                <c:out value="${consultation.diagnosis}" />
                                            </c:if>

                                        </option>

                                    </c:forEach>

                                </select>

                                <small class="text-muted">
                                    Select one of your consultations for this patient.
                                </small>

                            </div>

                        </div>

                    </div>


                    <!-- Medicine Details -->
                    <div class="form-section">

                        <h6 class="form-section-title">
                            Medicine Details
                        </h6>

                        <div class="row g-3">


                            <div class="col-md-6">

                                <label class="form-label">
                                    Medicine Name
                                    <span class="text-danger">*</span>
                                </label>

                                <input type="text"
                                       name="medicineName"
                                       class="form-control"
                                       maxlength="150"
                                       required
                                       placeholder="Enter medicine name">

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Dosage
                                </label>

                                <input type="text"
                                       name="dosage"
                                       class="form-control"
                                       maxlength="100"
                                       placeholder="e.g. 500 mg">

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Frequency
                                </label>

                                <input type="text"
                                       name="frequency"
                                       class="form-control"
                                       maxlength="100"
                                       placeholder="e.g. Twice daily">

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Duration
                                </label>

                                <input type="text"
                                       name="duration"
                                       class="form-control"
                                       maxlength="100"
                                       placeholder="e.g. 5 days">

                            </div>


                            <div class="col-12">

                                <label class="form-label">
                                    Medicine Instructions
                                </label>

                                <textarea name="medicineInstructions"
                                          class="form-control"
                                          rows="3"
                                          placeholder="Enter instructions for the patient"></textarea>

                            </div>

                        </div>

                    </div>


                    <div class="alert alert-info mb-0">

                        <i class="bi bi-info-circle"></i>

                        The prescription will be linked to the selected consultation.

                    </div>

                </div>


                <div class="modal-footer">

                    <button type="button"
                            class="btn btn-secondary"
                            data-bs-dismiss="modal">
                        Cancel
                    </button>

                    <button type="submit"
                            class="btn btn-primary">

                        <i class="bi bi-check-lg"></i>
                        Save Prescription

                    </button>

                </div>

            </form>

        </div>

    </div>

</div>


<!-- View Prescription Modal -->
<div class="modal fade" id="viewPrescriptionModal"
     tabindex="-1"
     aria-labelledby="viewPrescriptionModalLabel"
     aria-hidden="true">

    <div class="modal-dialog modal-dialog-centered">

        <div class="modal-content">

            <div class="modal-header">

                <h5 class="modal-title"
                    id="viewPrescriptionModalLabel">
                    Prescription Details
                </h5>

                <button type="button"
                        class="btn-close"
                        data-bs-dismiss="modal"></button>

            </div>


            <div class="modal-body">

                <div class="detail-row">
                    <span>Patient</span>
                    <strong id="viewPatient"></strong>
                </div>


                <div class="detail-row">
                    <span>Consultation Date</span>
                    <strong id="viewDate"></strong>
                </div>


                <div class="detail-row">
                    <span>Medicine</span>
                    <strong id="viewMedicine"></strong>
                </div>


                <div class="detail-row">
                    <span>Dosage</span>
                    <strong id="viewDosage"></strong>
                </div>


                <div class="detail-row">
                    <span>Frequency</span>
                    <strong id="viewFrequency"></strong>
                </div>


                <div class="detail-row">
                    <span>Duration</span>
                    <strong id="viewDuration"></strong>
                </div>


                <div class="notes-box">

                    <strong>Medicine Instructions</strong>

                    <p id="viewInstructions"></p>

                </div>

            </div>


            <div class="modal-footer">

                <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">
                    Close
                </button>

            </div>

        </div>

    </div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


<script>

    // Search and date filtering
    function filterPrescriptions() {

        const searchValue =
            document.getElementById("searchInput").value.toLowerCase().trim();

        const dateValue =
            document.getElementById("dateFilter").value;

        const rows =
            document.querySelectorAll("#prescriptionTable tbody tr[data-date]");

        let visibleCount = 0;

        rows.forEach(function(row) {

            const rowText = row.innerText.toLowerCase();
            const rowDate = row.dataset.date;

            const matchesSearch = rowText.includes(searchValue);

            const matchesDate =
                dateValue === "" || rowDate === dateValue;

            const visible = matchesSearch && matchesDate;

            row.style.display = visible ? "" : "none";

            if (visible) {
                visibleCount++;
            }

        });

        document.getElementById("noRecords").style.display =
            visibleCount === 0 ? "block" : "none";

    }


    document.getElementById("searchInput")
        .addEventListener("input", filterPrescriptions);

    document.getElementById("dateFilter")
        .addEventListener("change", filterPrescriptions);


    // View prescription details
    document.getElementById("viewPrescriptionModal")
        .addEventListener("show.bs.modal", function(event) {

            const button = event.relatedTarget;

            document.getElementById("viewPatient").textContent =
                button.dataset.patient || "-";

            document.getElementById("viewDate").textContent =
                button.dataset.date || "-";

            document.getElementById("viewMedicine").textContent =
                button.dataset.medicine || "-";

            document.getElementById("viewDosage").textContent =
                button.dataset.dosage || "-";

            document.getElementById("viewFrequency").textContent =
                button.dataset.frequency || "-";

            document.getElementById("viewDuration").textContent =
                button.dataset.duration || "-";

            document.getElementById("viewInstructions").textContent =
                button.dataset.instructions || "-";

        });


    // Sidebar toggle
    function toggleSidebar() {

        document.getElementById("appSidebar").classList.toggle("show");

    }

</script>

</body>
</html>
