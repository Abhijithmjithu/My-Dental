
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/doctor/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Appointments | MY DENTAL</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor/appointments.css">
</head>

<body>

<%@ include file="../includes/doctor/navbar.jsp" %>

<div class="app-layout">

    <%@ include file="../includes/doctor/sidebar.jsp" %>

    <main class="app-main">

        <div class="page-header">
            <div>
                <h2>My Appointments</h2>
                <p class="page-subtitle">
                    View your scheduled patient appointments.
                </p>
            </div>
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
        <div class="appointment-summary">

            <div class="appointment-summary-card">
                <div class="appointment-summary-icon">
                    <i class="bi bi-calendar-check"></i>
                </div>
                <div>
                    <p>Total Appointments</p>
                    <h3><c:out value="${totalAppointments != null ? totalAppointments : 0}" /></h3>
                </div>
            </div>

            <div class="appointment-summary-card">
                <div class="appointment-summary-icon booked-icon">
                    <i class="bi bi-clock"></i>
                </div>
                <div>
                    <p>Booked</p>
                    <h3><c:out value="${bookedAppointments != null ? bookedAppointments : 0}" /></h3>
                </div>
            </div>

            <div class="appointment-summary-card">
                <div class="appointment-summary-icon completed-icon">
                    <i class="bi bi-check-circle"></i>
                </div>
                <div>
                    <p>Completed</p>
                    <h3><c:out value="${completedAppointments != null ? completedAppointments : 0}" /></h3>
                </div>
            </div>

            <div class="appointment-summary-card">
                <div class="appointment-summary-icon cancelled-icon">
                    <i class="bi bi-x-circle"></i>
                </div>
                <div>
                    <p>Cancelled</p>
                    <h3><c:out value="${cancelledAppointments != null ? cancelledAppointments : 0}" /></h3>
                </div>
            </div>

        </div>


        <!-- Appointment List -->
        <div class="card doctor-appointment-list">

            <div class="card-header doctor-appointment-header">

                <div>
                    <h5>Appointment Records</h5>
                    <p>Appointments assigned to you</p>
                </div>

                <div class="doctor-appointment-filters">

                    <div class="doctor-appointment-search">
                        <i class="bi bi-search"></i>
                        <input type="text" id="appointmentSearch"
                               class="form-control"
                               placeholder="Search patients...">
                    </div>

                    <select class="form-select" id="appointmentStatus">
                        <option value="">All Status</option>
                        <option value="BOOKED">Booked</option>
                        <option value="COMPLETED">Completed</option>
                        <option value="CANCELLED">Cancelled</option>
                        <option value="NO_SHOW">No Show</option>
                    </select>

                </div>

            </div>

            <div class="card-body">

                <div class="table-responsive">

                    <table class="table align-middle doctor-appointment-table"
                           id="doctorAppointmentsTable">

                        <thead>
                            <tr>
                                <th>Patient</th>
                                <th>Phone Number</th>
                                <th>Date</th>
                                <th>Time</th>
                                <th>Type</th>
                                <th>Reason</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="appointment" items="${appointments}">

                                <tr data-status="${appointment.status}">

                                    <td>
                                        <strong>
                                            <c:out value="${appointment.patient.patientName}" />
                                        </strong>
                                        <small>
                                            Patient ID:
                                            <c:out value="${appointment.patient.patientId}" />
                                        </small>
                                    </td>

                                    <td>
                                        <c:out value="${appointment.patient.phone}" />
                                    </td>

                                    <td>
                                        <c:out value="${appointment.appointmentDate}" />
                                    </td>

                                    <td>
                                        <c:out value="${appointment.appointmentTime}" />
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${appointment.appointmentType == 'FOLLOW_UP'}">
                                                Follow-up
                                            </c:when>
                                            <c:otherwise>
                                                New Visit
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        <c:out value="${appointment.reason != null ? appointment.reason : '-'}" />
                                    </td>

                                    <td>
                                        <span class="badge-status status-${appointment.status}">
                                            <c:choose>
                                                <c:when test="${appointment.status == 'BOOKED'}">Booked</c:when>
                                                <c:when test="${appointment.status == 'COMPLETED'}">Completed</c:when>
                                                <c:when test="${appointment.status == 'CANCELLED'}">Cancelled</c:when>
                                                <c:when test="${appointment.status == 'NO_SHOW'}">No Show</c:when>
                                                <c:otherwise>
                                                    <c:out value="${appointment.status}" />
                                                </c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>

                                    <td>
                                        <button type="button"
                                                class="doctor-action-btn view-btn"
                                                title="View Appointment"
                                                data-bs-toggle="modal"
                                                data-bs-target="#viewAppointmentModal"
                                                data-name="<c:out value='${appointment.patient.patientName}'/>"
                                                data-phone="<c:out value='${appointment.patient.phone}'/>"
                                                data-patient-id="<c:out value='${appointment.patient.patientId}'/>"
                                                data-date="<c:out value='${appointment.appointmentDate}'/>"
                                                data-time="<c:out value='${appointment.appointmentTime}'/>"
                                                data-type="<c:out value='${appointment.appointmentType}'/>"
                                                data-reason="<c:out value='${appointment.reason}'/>"
                                                data-status="<c:out value='${appointment.status}'/>">
                                            <i class="bi bi-eye"></i>
                                        </button>

                                        <c:if test="${appointment.status == 'BOOKED'}">
                                            <form method="post" class="d-inline"
                                                action="${pageContext.request.contextPath}/doctor/appointments/status"
                                                onsubmit="return confirm('Mark this appointment as completed?');">
                                                <input type="hidden" name="appointmentId" value="${appointment.appointmentId}">
                                                <input type="hidden" name="status" value="COMPLETED">
                                                <button type="submit" class="btn btn-sm btn-success" title="Mark Completed">
                                                    <i class="bi bi-check-lg"></i>
                                                </button>
                                            </form>

                                            <form method="post" class="d-inline"
                                                action="${pageContext.request.contextPath}/doctor/appointments/status"
                                                onsubmit="return confirm('Mark this patient as a no show?');">
                                                <input type="hidden" name="appointmentId" value="${appointment.appointmentId}">
                                                <input type="hidden" name="status" value="NO_SHOW">
                                                <button type="submit" class="btn btn-sm btn-warning" title="No Show">
                                                    <i class="bi bi-person-x"></i>
                                                </button>
                                            </form>
                                        </c:if>
                                    </td>

                                </tr>

                            </c:forEach>

                            <c:if test="${empty appointments}">
                                <tr>
                                    <td colspan="8" class="text-center py-4">
                                        No appointments found.
                                    </td>
                                </tr>
                            </c:if>

                        </tbody>

                    </table>

                </div>

                <div class="doctor-appointment-footer">
                    Showing <span id="visibleAppointmentCount">0</span>
                    appointment records
                </div>

            </div>
        </div>

        <%@ include file="../includes/footer.jsp" %>

    </main>
</div>


<!-- View Appointment Modal -->
<div class="modal fade" id="viewAppointmentModal" tabindex="-1"
     aria-labelledby="viewAppointmentModalLabel" aria-hidden="true">

    <div class="modal-dialog modal-dialog-centered">

        <div class="modal-content">

            <div class="modal-header">
                <div>
                    <h5 class="modal-title" id="viewAppointmentModalLabel">
                        Appointment Details
                    </h5>
                    <p class="modal-subtitle">
                        Patient appointment information
                    </p>
                </div>

                <button type="button" class="btn-close"
                        data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">

                <div class="patient-detail-heading">
                    <div class="patient-detail-avatar">
                        <i class="bi bi-person"></i>
                    </div>

                    <div>
                        <h5 id="detailPatientName">Patient Name</h5>
                        <p id="detailPatientId">Patient Information</p>
                    </div>
                </div>

                <div class="patient-detail-grid">

                    <div class="patient-detail-item">
                        <label>Phone Number</label>
                        <p id="detailPhone">-</p>
                    </div>

                    <div class="patient-detail-item">
                        <label>Appointment Type</label>
                        <p id="detailType">-</p>
                    </div>

                    <div class="patient-detail-item">
                        <label>Date</label>
                        <p id="detailDate">-</p>
                    </div>

                    <div class="patient-detail-item">
                        <label>Time</label>
                        <p id="detailTime">-</p>
                    </div>

                    <div class="patient-detail-item">
                        <label>Reason</label>
                        <p id="detailReason">-</p>
                    </div>

                    <div class="patient-detail-item">
                        <label>Status</label>
                        <p id="detailStatus">-</p>
                    </div>

                </div>

                <div class="modal-footer px-0 pb-0">
                    <button type="button" class="btn btn-secondary"
                            data-bs-dismiss="modal">
                        Close
                    </button>
                </div>

            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Search and status filter
    function filterDoctorAppointments() {

        const searchValue = document.getElementById("appointmentSearch")
            .value.toLowerCase().trim();

        const statusValue = document.getElementById("appointmentStatus")
            .value;

        const rows = document.querySelectorAll(
            "#doctorAppointmentsTable tbody tr[data-status]"
        );

        let visibleCount = 0;

        rows.forEach(function(row) {

            const rowText = row.textContent.toLowerCase();
            const rowStatus = row.dataset.status;

            const matchesSearch = rowText.includes(searchValue);
            const matchesStatus = statusValue === "" || rowStatus === statusValue;

            const visible = matchesSearch && matchesStatus;

            row.style.display = visible ? "" : "none";

            if (visible) {
                visibleCount++;
            }
        });

        document.getElementById("visibleAppointmentCount").textContent =
            visibleCount;
    }

    document.getElementById("appointmentSearch")
        .addEventListener("input", filterDoctorAppointments);

    document.getElementById("appointmentStatus")
        .addEventListener("change", filterDoctorAppointments);


    // View appointment details
    document.getElementById("viewAppointmentModal")
        .addEventListener("show.bs.modal", function(event) {

            const button = event.relatedTarget;

            document.getElementById("detailPatientName").textContent =
                button.dataset.name || "-";

            document.getElementById("detailPatientId").textContent =
                "Patient ID: " + (button.dataset.patientId || "-");

            document.getElementById("detailPhone").textContent =
                button.dataset.phone || "-";

            document.getElementById("detailDate").textContent =
                button.dataset.date || "-";

            document.getElementById("detailTime").textContent =
                button.dataset.time || "-";

            document.getElementById("detailType").textContent =
                button.dataset.type === "FOLLOW_UP" ? "Follow-up" : "New Visit";

            document.getElementById("detailReason").textContent =
                button.dataset.reason || "-";

            document.getElementById("detailStatus").textContent =
                (button.dataset.status || "-").replace("_", " ");
        });


    // Initial record count
    document.addEventListener("DOMContentLoaded", filterDoctorAppointments);


    // Sidebar toggle
    function toggleSidebar() {
        document.getElementById("appSidebar").classList.toggle("show");
    }
</script>

</body>
</html>
