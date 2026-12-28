
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/doctor/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Consultations | MY DENTAL</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/doctor/consultations.css">
</head>

<body>

<%@ include file="../includes/doctor/navbar.jsp" %>

<div class="app-layout">

    <%@ include file="../includes/doctor/sidebar.jsp" %>

    <main class="app-main">

        <div class="page-header">
            <div>
                <h2>Consultations</h2>
                <p class="page-subtitle">
                    View and manage your patient consultations and treatments.
                </p>
            </div>

            <button class="btn btn-primary" data-bs-toggle="modal"
                    data-bs-target="#addConsultationModal">
                <i class="bi bi-plus-lg"></i> Add Consultation
            </button>
        </div>

        <!-- Messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show">
                <c:out value="${successMessage}" />
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show">
                <c:out value="${errorMessage}" />
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>


        <!-- Summary Cards -->
        <div class="summary-grid">

            <div class="summary-card">
                <div class="summary-icon icon-total">
                    <i class="bi bi-clipboard2-pulse"></i>
                </div>
                <div>
                    <p>Total Consultations</p>
                    <h3>
                        <c:out value="${totalConsultations != null ? totalConsultations : 0}" />
                    </h3>
                </div>
            </div>

            <div class="summary-card">
                <div class="summary-icon icon-completed">
                    <i class="bi bi-check-circle"></i>
                </div>
                <div>
                    <p>Completed Treatments</p>
                    <h3>
                        <c:out value="${completedConsultations != null ? completedConsultations : 0}" />
                    </h3>
                </div>
            </div>

            <div class="summary-card">
                <div class="summary-icon icon-planned">
                    <i class="bi bi-hourglass-split"></i>
                </div>
                <div>
                    <p>Planned Treatments</p>
                    <h3>
                        <c:out value="${plannedConsultations != null ? plannedConsultations : 0}" />
                    </h3>
                </div>
            </div>

        </div>


        <!-- Consultation Table -->
        <div class="card consultation-card">

            <div class="card-header">

                <div>
                    <h5>
                        <i class="bi bi-clipboard2-pulse"></i>
                        Consultation Records
                    </h5>
                </div>

            </div>

            <div class="card-body">

                <div class="filter-row">

                    <div class="search-box">
                        <i class="bi bi-search"></i>
                        <input type="text" id="searchInput"
                               placeholder="Search patient name...">
                    </div>

                    <div class="filter-group">
                        <select id="statusFilter" class="form-select">
                            <option value="">All Treatment Status</option>
                            <option value="COMPLETED">Completed</option>
                            <option value="PLANNED">Planned</option>
                            <option value="CANCELLED">Cancelled</option>
                        </select>
                    </div>

                </div>


                <div class="table-responsive">

                    <table class="table consultation-table"
                           id="consultationTable">

                        <thead>
                            <tr>
                                <th>Patient</th>
                                <th>Date</th>
                                <th>Appointment</th>
                                <th>Symptoms</th>
                                <th>Diagnosis</th>
                                <th>Treatment</th>
                                <th>Amount</th>
                                <th>Treatment Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="consultation" items="${consultations}">

                                <tr data-status="${consultation.treatmentStatus}">

                                    <td>
                                        <strong>
                                            <c:out value="${consultation.patient.patientName}" />
                                        </strong>
                                    </td>

                                    <td>
                                        <c:out value="${consultation.consultationDate}" />
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty consultation.appointment}">
                                                #<c:out value="${consultation.appointment.appointmentId}" />
                                            </c:when>
                                            <c:otherwise>
                                                -
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        <c:out value="${consultation.symptoms}" />
                                    </td>

                                    <td>
                                        <c:out value="${consultation.diagnosis}" />
                                    </td>

                                    <td>
                                        <c:out value="${consultation.treatmentName != null ? consultation.treatmentName : '-'}" />
                                    </td>

                                    <td>
                                        ₹<c:out value="${consultation.treatmentPrice}" />
                                    </td>

                                    <td>
                                        <span class="badge-status status-${consultation.treatmentStatus}">
                                            <c:out value="${consultation.treatmentStatus}" />
                                        </span>
                                    </td>

                                    <td>

                                        <button type="button"
                                                class="btn btn-sm btn-secondary view-consultation-btn"
                                                data-bs-toggle="modal"
                                                data-bs-target="#viewConsultationModal"
                                                data-patient="<c:out value='${consultation.patient.patientName}'/>"
                                                data-date="<c:out value='${consultation.consultationDate}'/>"
                                                data-appointment="<c:out value='${consultation.appointment.appointmentId}'/>"
                                                data-symptoms="<c:out value='${consultation.symptoms}'/>"
                                                data-diagnosis="<c:out value='${consultation.diagnosis}'/>"
                                                data-treatment="<c:out value='${consultation.treatmentName}'/>"
                                                data-amount="<c:out value='${consultation.treatmentPrice}'/>"
                                                data-status="<c:out value='${consultation.treatmentStatus}'/>"
                                                data-notes="<c:out value='${consultation.notes}'/>">
                                            <i class="bi bi-eye"></i>
                                        </button>

                                        <button type="button" class="btn btn-sm btn-primary" title="Edit"
                                                data-bs-toggle="modal" data-bs-target="#editConsultationModal"
                                                data-id="<c:out value='${consultation.consultationId}'/>"
                                                data-symptoms="<c:out value='${consultation.symptoms}'/>"
                                                data-diagnosis="<c:out value='${consultation.diagnosis}'/>"
                                                data-notes="<c:out value='${consultation.notes}'/>"
                                                data-treatment="<c:out value='${consultation.treatmentName}'/>"
                                                data-amount="<c:out value='${consultation.treatmentPrice}'/>"
                                                data-status="<c:out value='${consultation.treatmentStatus}'/>">
                                            <i class="bi bi-pencil-square"></i>
                                        </button>

                                    </td>

                                </tr>

                            </c:forEach>

                            <c:if test="${empty consultations}">
                                <tr>
                                    <td colspan="9" class="text-center py-4">
                                        No consultations found.
                                    </td>
                                </tr>
                            </c:if>

                        </tbody>

                    </table>

                </div>

                <div id="noRecords" class="empty-message" style="display:none;">
                    <i class="bi bi-search"></i>
                    <p>No consultations found.</p>
                </div>

            </div>
        </div>

        <%@ include file="../includes/footer.jsp" %>

    </main>
</div>


<!-- Add Consultation Modal -->
<div class="modal fade" id="addConsultationModal" tabindex="-1"
     aria-labelledby="addConsultationModalLabel" aria-hidden="true">

    <div class="modal-dialog modal-lg modal-dialog-centered">

        <div class="modal-content">

            <div class="modal-header">
                <div>
                    <h5 class="modal-title" id="addConsultationModalLabel">
                        Add Consultation
                    </h5>
                    <p class="modal-subtitle">
                        Enter the patient's consultation and treatment details.
                    </p>
                </div>

                <button type="button" class="btn-close"
                        data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">

                <form id="addConsultationForm" method="post"
                      action="${pageContext.request.contextPath}/doctor/consultations/save">

                    <!-- Related Appointment -->
                    <div class="mb-3">
                        <label class="form-label">Related Appointment</label>

                        <select name="appointmentId" id="appointmentId"
                                class="form-select">

                            <option value="">Select Appointment (Optional)</option>

                            <c:forEach var="appointment" items="${availableAppointments}">
                                <option value="${appointment.appointmentId}"
                                        data-patient-id="${appointment.patient.patientId}">
                                    #<c:out value="${appointment.appointmentId}" />
                                    -
                                    <c:out value="${appointment.patient.patientName}" />
                                    -
                                    <c:out value="${appointment.appointmentDate}" />
                                </option>
                            </c:forEach>

                        </select>

                        <small class="text-muted">
                            Select an appointment if this consultation is related to one.
                        </small>
                    </div>


                    <!-- Patient -->
                    <div class="mb-3">
                        <label class="form-label">
                            Patient <span class="text-danger">*</span>
                        </label>

                        <select name="patientId" id="patientId"
                                class="form-select" required>

                            <option value="">Select Patient</option>

                            <c:forEach var="patient" items="${patients}">
                                <option value="${patient.patientId}">
                                    <c:out value="${patient.patientName}" />
                                    (ID: <c:out value="${patient.patientId}" />)
                                </option>
                            </c:forEach>

                        </select>
                    </div>


                    <!-- Symptoms -->
                    <div class="mb-3">
                        <label class="form-label">Symptoms</label>

                        <textarea name="symptoms" class="form-control"
                                  rows="3"
                                  placeholder="Enter patient symptoms"></textarea>
                    </div>


                    <!-- Diagnosis -->
                    <div class="mb-3">
                        <label class="form-label">Diagnosis</label>

                        <textarea name="diagnosis" class="form-control"
                                  rows="3"
                                  placeholder="Enter diagnosis"></textarea>
                    </div>


                    <!-- Clinical Notes -->
                    <div class="mb-3">
                        <label class="form-label">Clinical Notes</label>

                        <textarea name="notes" class="form-control"
                                  rows="3"
                                  placeholder="Enter clinical notes"></textarea>
                    </div>


                    <!-- Treatment -->
                    <div class="mb-3">
                        <label class="form-label">Treatment Name</label>

                        <input type="text" name="treatmentName"
                               class="form-control" maxlength="150"
                               placeholder="Enter treatment name">
                    </div>


                    <!-- Treatment Price -->
                    <div class="mb-3">
                        <label class="form-label">Treatment Price</label>

                        <input type="number" name="treatmentPrice"
                               class="form-control"
                               min="0" step="0.01" value="0.00">
                    </div>


                    <!-- Treatment Status -->
                    <div class="mb-3">
                        <label class="form-label">Treatment Status</label>

                        <select name="treatmentStatus" class="form-select" required>
                            <option value="PLANNED">Planned</option>
                            <option value="COMPLETED">Completed</option>
                            <option value="CANCELLED">Cancelled</option>
                        </select>
                    </div>


                    <div class="d-flex justify-content-end gap-2">

                        <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">
                            Cancel
                        </button>

                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-check-lg"></i> Save Consultation
                        </button>

                    </div>

                </form>

            </div>
        </div>
    </div>
</div>


<!-- View Consultation Modal -->
<div class="modal fade" id="viewConsultationModal" tabindex="-1"
     aria-labelledby="viewConsultationModalLabel" aria-hidden="true">

    <div class="modal-dialog modal-dialog-centered">

        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title" id="viewConsultationModalLabel">
                    Consultation Details
                </h5>

                <button type="button" class="btn-close"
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
                    <span>Appointment ID</span>
                    <strong id="viewAppointment"></strong>
                </div>

                <div class="detail-row">
                    <span>Symptoms</span>
                    <strong id="viewSymptoms"></strong>
                </div>

                <div class="detail-row">
                    <span>Diagnosis</span>
                    <strong id="viewDiagnosis"></strong>
                </div>

                <div class="detail-row">
                    <span>Treatment</span>
                    <strong id="viewTreatment"></strong>
                </div>

                <div class="detail-row">
                    <span>Amount</span>
                    <strong id="viewAmount"></strong>
                </div>

                <div class="detail-row">
                    <span>Treatment Status</span>
                    <strong id="viewStatus"></strong>
                </div>

                <div class="notes-box">
                    <strong>Clinical Notes</strong>
                    <p id="viewNotes"></p>
                </div>

            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-secondary"
                        data-bs-dismiss="modal">
                    Close
                </button>
            </div>

        </div>
    </div>
</div>


<div class="modal fade" id="editConsultationModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title">Edit Consultation</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <form method="post"
                      action="${pageContext.request.contextPath}/doctor/consultations/update">

                    <input type="hidden" name="consultationId" id="editConsultationId">

                    <div class="mb-3">
                        <label class="form-label">Symptoms</label>
                        <textarea name="symptoms" id="editSymptoms" class="form-control" rows="2"></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Diagnosis</label>
                        <textarea name="diagnosis" id="editDiagnosis" class="form-control" rows="2"></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Clinical Notes</label>
                        <textarea name="notes" id="editNotes" class="form-control" rows="2"></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Treatment Name</label>
                        <input type="text" name="treatmentName" id="editTreatmentName"
                               class="form-control" maxlength="150">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Treatment Price (₹)</label>
                        <input type="number" name="treatmentPrice" id="editTreatmentPrice"
                               class="form-control" min="0" step="0.01">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Treatment Status</label>
                        <select name="treatmentStatus" id="editTreatmentStatus" class="form-select" required>
                            <option value="PLANNED">Planned</option>
                            <option value="COMPLETED">Completed</option>
                            <option value="CANCELLED">Cancelled</option>
                        </select>
                    </div>

                    <div class="d-flex justify-content-end gap-2">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Update Consultation</button>
                    </div>

                </form>
            </div>

        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>

    // Search and filter consultations
    function filterConsultations() {

        const searchValue =
            document.getElementById("searchInput").value.toLowerCase().trim();

        const statusValue =
            document.getElementById("statusFilter").value;

        const rows =
            document.querySelectorAll("#consultationTable tbody tr[data-status]");

        let visibleCount = 0;

        rows.forEach(function(row) {

            const patientName = row.cells[0].innerText.toLowerCase();
            const status = row.dataset.status;

            const matchesSearch = patientName.includes(searchValue);
            const matchesStatus =
                statusValue === "" || status === statusValue;

            const visible = matchesSearch && matchesStatus;

            row.style.display = visible ? "" : "none";

            if (visible) {
                visibleCount++;
            }
        });

        document.getElementById("noRecords").style.display =
            visibleCount === 0 ? "block" : "none";
    }

    document.getElementById("searchInput")
        .addEventListener("input", filterConsultations);

    document.getElementById("statusFilter")
        .addEventListener("change", filterConsultations);


    // View consultation details
    document.getElementById("viewConsultationModal")
        .addEventListener("show.bs.modal", function(event) {

            const button = event.relatedTarget;

            document.getElementById("viewPatient").textContent =
                button.dataset.patient || "-";

            document.getElementById("viewDate").textContent =
                button.dataset.date || "-";

            document.getElementById("viewAppointment").textContent =
                button.dataset.appointment || "-";

            document.getElementById("viewSymptoms").textContent =
                button.dataset.symptoms || "-";

            document.getElementById("viewDiagnosis").textContent =
                button.dataset.diagnosis || "-";

            document.getElementById("viewTreatment").textContent =
                button.dataset.treatment || "-";

            document.getElementById("viewAmount").textContent =
                "₹" + (button.dataset.amount || "0.00");

            document.getElementById("viewStatus").textContent =
                button.dataset.status || "-";

            document.getElementById("viewNotes").textContent =
                button.dataset.notes || "-";
        });


    // Automatically select the patient when an appointment is selected
    const appointmentSelect = document.getElementById("appointmentId");
    const patientSelect = document.getElementById("patientId");

    appointmentSelect.addEventListener("change", function() {

        const selectedOption = this.options[this.selectedIndex];

        if (!this.value) {
            patientSelect.value = "";
            return;
        }

        const patientId = selectedOption.dataset.patientId;

        if (patientId) {
            patientSelect.value = patientId;
        }
    });


    // Sidebar toggle
    function toggleSidebar() {
        document.getElementById("appSidebar").classList.toggle("show");
    }

    // Fill the edit form with the selected consultation
    document.getElementById("editConsultationModal")
        .addEventListener("show.bs.modal", function (event) {
            const data = event.relatedTarget.dataset;

            document.getElementById("editConsultationId").value = data.id;
            document.getElementById("editSymptoms").value = data.symptoms;
            document.getElementById("editDiagnosis").value = data.diagnosis;
            document.getElementById("editNotes").value = data.notes;
            document.getElementById("editTreatmentName").value = data.treatment;
            document.getElementById("editTreatmentPrice").value = data.amount;
            document.getElementById("editTreatmentStatus").value = data.status;
        });

</script>

</body>
</html>
