
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="../includes/admin/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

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
    href="${pageContext.request.contextPath}/css/admin/consultations.css">
</head>

<body>

    <%@ include file="../includes/admin/navbar.jsp"%>

    <div class="app-layout">

        <%@ include file="../includes/admin/sidebar.jsp"%>

        <main class="app-main">

            <!-- Page Header -->
            <div class="page-header">
                <div>
                    <h2>Consultations</h2>
                    <p class="page-subtitle">
                        View patient consultation, diagnosis and treatment records.
                    </p>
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
            <div class="consultation-summary">

                <div class="consultation-summary-card">
                    <div class="consultation-summary-icon">
                        <i class="bi bi-clipboard2-pulse"></i>
                    </div>
                    <div>
                        <p>Total Consultations</p>
                        <h3>${totalConsultations}</h3>
                    </div>
                </div>

                <div class="consultation-summary-card">
                    <div class="consultation-summary-icon completed-icon">
                        <i class="bi bi-check-circle"></i>
                    </div>
                    <div>
                        <p>Completed Treatments</p>
                        <h3>${completedConsultations}</h3>
                    </div>
                </div>

                <div class="consultation-summary-card">
                    <div class="consultation-summary-icon planned-icon">
                        <i class="bi bi-clock"></i>
                    </div>
                    <div>
                        <p>Planned Treatments</p>
                        <h3>${plannedConsultations}</h3>
                    </div>
                </div>

            </div>

            <!-- Consultation List -->
            <div class="card consultation-list-card">

                <div class="card-header consultation-card-header">

                    <div>
                        <h5>Consultation History</h5>
                        <p>View patient diagnosis and treatment records</p>
                    </div>

                    <div class="consultation-filters">

                        <div class="consultation-search">
                            <i class="bi bi-search"></i>
                            <input type="text" id="consultationSearch"
                                class="form-control"
                                placeholder="Search consultations...">
                        </div>

                        <select class="form-select" id="treatmentFilter">
                            <option value="">All Treatment Status</option>
                            <option value="PLANNED">Planned</option>
                            <option value="COMPLETED">Completed</option>
                            <option value="CANCELLED">Cancelled</option>
                        </select>

                    </div>

                </div>

                <div class="card-body">

                    <div class="table-responsive">

                        <table class="table align-middle consultation-table"
                            id="consultationsTable">

                            <thead>
                                <tr>
                                    <th>Patient</th>
                                    <th>Doctor</th>
                                    <th>Date</th>
                                    <th>Symptoms</th>
                                    <th>Diagnosis</th>
                                    <th>Treatment</th>
                                    <th>Amount</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="consultation" items="${consultations}">

                                    <tr>

                                        <td>
                                            <strong>
                                                <c:out value="${consultation.patient.patientName}"/>
                                            </strong>
                                        </td>

                                        <td>
                                            <c:out value="${consultation.doctor.doctorName}"/>
                                        </td>

                                        <td>
                                            <c:out value="${consultation.consultationDate}"/>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty consultation.symptoms}">
                                                    <c:out value="${consultation.symptoms}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty consultation.diagnosis}">
                                                    <c:out value="${consultation.diagnosis}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty consultation.treatmentName}">
                                                    <c:out value="${consultation.treatmentName}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td class="treatment-amount">
                                            ₹<c:out value="${consultation.treatmentPrice}"/>
                                        </td>

                                        <td>
                                            <span class="badge-status status-${consultation.treatmentStatus}">
                                                <c:out value="${consultation.treatmentStatus}"/>
                                            </span>
                                        </td>

                                        <td>
                                            <button type="button"
                                                class="action-btn view-btn"
                                                title="View Consultation"
                                                data-bs-toggle="modal"
                                                data-bs-target="#viewConsultationModal"
                                                data-patient="<c:out value='${consultation.patient.patientName}'/>"
                                                data-doctor="<c:out value='${consultation.doctor.doctorName}'/>"
                                                data-date="<c:out value='${consultation.consultationDate}'/>"
                                                data-symptoms="<c:out value='${consultation.symptoms}'/>"
                                                data-diagnosis="<c:out value='${consultation.diagnosis}'/>"
                                                data-treatment="<c:out value='${consultation.treatmentName}'/>"
                                                data-amount="<c:out value='${consultation.treatmentPrice}'/>"
                                                data-status="<c:out value='${consultation.treatmentStatus}'/>"
                                                data-notes="<c:out value='${consultation.notes}'/>">
                                                <i class="bi bi-eye"></i>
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

                    <div id="noRecords" class="text-center py-4"
                        style="display: none;">
                        <i class="bi bi-search fs-3 text-muted"></i>
                        <p class="text-muted mt-2 mb-0">
                            No consultations found.
                        </p>
                    </div>

                    <div class="consultation-table-footer">
                        Showing ${totalConsultations} consultations
                    </div>

                </div>
            </div>

            <%@ include file="../includes/footer.jsp"%>

        </main>
    </div>


    <!-- View Consultation Modal -->
    <div class="modal fade" id="viewConsultationModal" tabindex="-1"
        aria-labelledby="viewConsultationModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">

            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="viewConsultationModalLabel">
                            Consultation Details
                        </h5>
                        <p class="modal-subtitle">
                            Patient diagnosis and treatment information.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Patient</label>
                            <p class="detail-value" id="viewPatient"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Doctor</label>
                            <p class="detail-value" id="viewDoctor"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Consultation Date</label>
                            <p class="detail-value" id="viewDate"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Treatment Status</label>
                            <p class="detail-value" id="viewStatus"></p>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Symptoms</label>
                            <p class="detail-value" id="viewSymptoms"></p>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Diagnosis</label>
                            <p class="detail-value" id="viewDiagnosis"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Treatment</label>
                            <p class="detail-value" id="viewTreatment"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Treatment Amount</label>
                            <p class="detail-value" id="viewAmount"></p>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Clinical Notes</label>
                            <p class="detail-value" id="viewNotes"></p>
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

        // Search and filter consultations
        function filterConsultations() {

            const searchValue = document.getElementById("consultationSearch")
                .value.toLowerCase();

            const statusValue = document.getElementById("treatmentFilter")
                .value.toLowerCase();

            const rows = document.querySelectorAll("#consultationsTable tbody tr");

            let visibleCount = 0;

            rows.forEach(function (row) {

                const rowText = row.textContent.toLowerCase();
                const statusBadge = row.querySelector(".badge-status");

                const rowStatus = statusBadge
                    ? statusBadge.className.toLowerCase()
                    : "";

                const matchesSearch = rowText.includes(searchValue);

                const matchesStatus = statusValue === "" ||
                    rowStatus.includes("status-" + statusValue);

                if (matchesSearch && matchesStatus) {
                    row.style.display = "";
                    visibleCount++;
                } else {
                    row.style.display = "none";
                }

            });

            document.getElementById("noRecords").style.display =
                visibleCount === 0 ? "block" : "none";
        }

        document.getElementById("consultationSearch")
            .addEventListener("keyup", filterConsultations);

        document.getElementById("treatmentFilter")
            .addEventListener("change", filterConsultations);


        // View consultation details
        document.getElementById("viewConsultationModal")
            .addEventListener("show.bs.modal", function (event) {

                const button = event.relatedTarget;

                document.getElementById("viewPatient").textContent =
                    button.dataset.patient || "—";

                document.getElementById("viewDoctor").textContent =
                    button.dataset.doctor || "—";

                document.getElementById("viewDate").textContent =
                    button.dataset.date || "—";

                document.getElementById("viewSymptoms").textContent =
                    button.dataset.symptoms || "—";

                document.getElementById("viewDiagnosis").textContent =
                    button.dataset.diagnosis || "—";

                document.getElementById("viewTreatment").textContent =
                    button.dataset.treatment || "—";

                document.getElementById("viewAmount").textContent =
                    button.dataset.amount
                        ? "₹" + button.dataset.amount
                        : "—";

                document.getElementById("viewStatus").textContent =
                    button.dataset.status || "—";

                document.getElementById("viewNotes").textContent =
                    button.dataset.notes || "—";
            });


        // Sidebar toggle
        function toggleSidebar() {
            document.getElementById("appSidebar").classList.toggle("show");
        }

    </script>

</body>
</html>
