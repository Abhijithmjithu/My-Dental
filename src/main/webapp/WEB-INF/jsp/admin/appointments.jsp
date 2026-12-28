
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="../includes/admin/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Appointments | MY DENTAL</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/admin/appointments.css">
</head>

<body>

    <%@ include file="../includes/admin/navbar.jsp"%>

    <div class="app-layout">

        <%@ include file="../includes/admin/sidebar.jsp"%>

        <main class="app-main">

            <!-- Page Header -->
            <div class="page-header">
                <div>
                    <h2>Appointments</h2>
                    <p class="page-subtitle">Schedule and manage patient appointments.</p>
                </div>

                <button class="btn btn-primary" data-bs-toggle="modal"
                    data-bs-target="#addAppointmentModal">
                    <i class="bi bi-plus-lg"></i> New Appointment
                </button>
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
            <div class="appointment-summary">

                <div class="appointment-summary-card">
                    <div class="appointment-summary-icon">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                    <div>
                        <p>Total Appointments</p>
                        <h3>${totalAppointments}</h3>
                    </div>
                </div>

                <div class="appointment-summary-card">
                    <div class="appointment-summary-icon booked-icon">
                        <i class="bi bi-clock"></i>
                    </div>
                    <div>
                        <p>Booked</p>
                        <h3>${bookedAppointments}</h3>
                    </div>
                </div>

                <div class="appointment-summary-card">
                    <div class="appointment-summary-icon completed-icon">
                        <i class="bi bi-check-circle"></i>
                    </div>
                    <div>
                        <p>Completed</p>
                        <h3>${completedAppointments}</h3>
                    </div>
                </div>

                <div class="appointment-summary-card">
                    <div class="appointment-summary-icon cancelled-icon">
                        <i class="bi bi-x-circle"></i>
                    </div>
                    <div>
                        <p>Cancelled</p>
                        <h3>${cancelledAppointments}</h3>
                    </div>
                </div>

            </div>

            <!-- Appointment List -->
            <div class="card appointment-list-card">

                <div class="card-header appointment-card-header">

                    <div>
                        <h5>Appointment Details</h5>
                        <p>View and manage scheduled appointments</p>
                    </div>

                    <div class="appointment-filters">

                        <div class="appointment-search">
                            <i class="bi bi-search"></i>
                            <input type="text" id="appointmentSearch"
                                class="form-control"
                                placeholder="Search appointments...">
                        </div>

                        <select class="form-select" id="statusFilter">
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

                        <table class="table align-middle appointment-table"
                            id="appointmentsTable">

                            <thead>
                                <tr>
                                    <th>Patient</th>
                                    <th>Doctor</th>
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

                                    <tr>
                                        <td>
                                            <strong>
                                                <c:out value="${appointment.patient.patientName}"/>
                                            </strong>
                                        </td>

                                        <td>
                                            <c:out value="${appointment.doctor.doctorName}"/>
                                        </td>

                                        <td>
                                            <c:out value="${appointment.appointmentDate}"/>
                                        </td>

                                        <td>
                                            <c:out value="${appointment.appointmentTime}"/>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${appointment.appointmentType == 'NEW_VISIT'}">
                                                    New Visit
                                                </c:when>
                                                <c:when test="${appointment.appointmentType == 'FOLLOW_UP'}">
                                                    Follow Up
                                                </c:when>
                                                <c:otherwise>
                                                    <c:out value="${appointment.appointmentType}"/>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty appointment.reason}">
                                                    <c:out value="${appointment.reason}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <span class="badge-status status-${appointment.status}">
                                                <c:choose>
                                                    <c:when test="${appointment.status == 'NO_SHOW'}">
                                                        No Show
                                                    </c:when>
                                                    <c:otherwise>
                                                        <c:out value="${appointment.status}"/>
                                                    </c:otherwise>
                                                </c:choose>
                                            </span>
                                        </td>

                                        <td>

                                            <!-- View -->
                                            <button type="button"
                                                class="action-btn view-btn"
                                                title="View"
                                                data-bs-toggle="modal"
                                                data-bs-target="#viewAppointmentModal"
                                                data-id="<c:out value='${appointment.appointmentId}'/>"
                                                data-patient="<c:out value='${appointment.patient.patientName}'/>"
                                                data-doctor="<c:out value='${appointment.doctor.doctorName}'/>"
                                                data-date="<c:out value='${appointment.appointmentDate}'/>"
                                                data-time="<c:out value='${appointment.appointmentTime}'/>"
                                                data-type="<c:out value='${appointment.appointmentType}'/>"
                                                data-reason="<c:out value='${appointment.reason}'/>"
                                                data-status="<c:out value='${appointment.status}'/>">

                                                <i class="bi bi-eye"></i>
                                            </button>

                                            <!-- Edit -->
                                            <button type="button"
                                                class="action-btn edit-btn"
                                                title="Edit"
                                                data-bs-toggle="modal"
                                                data-bs-target="#editAppointmentModal"
                                                data-id="<c:out value='${appointment.appointmentId}'/>"
                                                data-patient-id="<c:out value='${appointment.patient.patientId}'/>"
                                                data-doctor-id="<c:out value='${appointment.doctor.doctorId}'/>"
                                                data-date="<c:out value='${appointment.appointmentDate}'/>"
                                                data-time="<c:out value='${appointment.appointmentTime}'/>"
                                                data-type="<c:out value='${appointment.appointmentType}'/>"
                                                data-reason="<c:out value='${appointment.reason}'/>"
                                                data-status="<c:out value='${appointment.status}'/>">

                                                <i class="bi bi-pencil-square"></i>
                                            </button>

                                            <!-- Delete -->
                                            <button type="button"
                                                class="action-btn delete-btn"
                                                title="Delete"
                                                data-bs-toggle="modal"
                                                data-bs-target="#deleteAppointmentModal"
                                                data-id="<c:out value='${appointment.appointmentId}'/>"
                                                data-patient="<c:out value='${appointment.patient.patientName}'/>">

                                                <i class="bi bi-trash"></i>
                                            </button>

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

                    <div class="appointment-table-footer">
                        Showing ${totalAppointments} appointments
                    </div>

                </div>
            </div>

            <%@ include file="../includes/footer.jsp"%>

        </main>
    </div>


    <!-- Add Appointment Modal -->
    <div class="modal fade" id="addAppointmentModal" tabindex="-1"
        aria-labelledby="addAppointmentModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="addAppointmentModalLabel">
                            New Appointment
                        </h5>
                        <p class="modal-subtitle">
                            Enter the details to schedule an appointment.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <form action="${pageContext.request.contextPath}/admin/appointments/save"
                        method="post">

                        <div class="row g-3">

                            <div class="col-md-6">
                                <label class="form-label">
                                    Patient <span class="required">*</span>
                                </label>

                                <select name="patientId" class="form-select" required>
                                    <option value="">Select patient</option>

                                    <c:forEach var="patient" items="${patients}">
                                        <option value="${patient.patientId}">
                                            <c:out value="${patient.patientName}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">
                                    Doctor <span class="required">*</span>
                                </label>

                                <select name="doctorId" class="form-select" required>
                                    <option value="">Select doctor</option>

                                    <c:forEach var="doctor" items="${doctors}">
                                        <option value="${doctor.doctorId}">
                                            <c:out value="${doctor.doctorName}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">
                                    Appointment Date <span class="required">*</span>
                                </label>

                                <input type="date" name="appointmentDate"
                                    class="form-control" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">
                                    Appointment Time <span class="required">*</span>
                                </label>

                                <input type="time" name="appointmentTime"
                                    class="form-control" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">
                                    Appointment Type <span class="required">*</span>
                                </label>

                                <select name="appointmentType" class="form-select" required>
                                    <option value="">Select type</option>
                                    <option value="NEW_VISIT">New Visit</option>
                                    <option value="FOLLOW_UP">Follow Up</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Status</label>

                                <select name="status" class="form-select">
                                    <option value="BOOKED">Booked</option>
                                    <option value="CANCELLED">Cancelled</option>
                                </select>
                            </div>

                            <div class="col-12">
                                <label class="form-label">Reason for Visit</label>

                                <textarea name="reason" class="form-control"
                                    rows="3" maxlength="255"
                                    placeholder="Describe the reason for appointment"></textarea>
                            </div>

                        </div>

                        <div class="modal-footer px-0 pb-0">

                            <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">Cancel</button>

                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-calendar-plus"></i>
                                Schedule Appointment
                            </button>

                        </div>

                    </form>

                </div>
            </div>
        </div>
    </div>


    <!-- Edit Appointment Modal -->
    <div class="modal fade" id="editAppointmentModal" tabindex="-1"
        aria-labelledby="editAppointmentModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="editAppointmentModalLabel">
                            Edit Appointment
                        </h5>
                        <p class="modal-subtitle">
                            Update appointment details.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <form action="${pageContext.request.contextPath}/admin/appointments/save"
                        method="post">

                        <input type="hidden" name="appointmentId" id="editAppointmentId">

                        <div class="row g-3">

                            <div class="col-md-6">
                                <label class="form-label">Patient</label>

                                <select name="patientId" id="editPatientId"
                                    class="form-select" required>
                                    <option value="">Select patient</option>

                                    <c:forEach var="patient" items="${patients}">
                                        <option value="${patient.patientId}">
                                            <c:out value="${patient.patientName}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Doctor</label>

                                <select name="doctorId" id="editDoctorId"
                                    class="form-select" required>
                                    <option value="">Select doctor</option>

                                    <c:forEach var="doctor" items="${doctors}">
                                        <option value="${doctor.doctorId}">
                                            <c:out value="${doctor.doctorName}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Appointment Date</label>

                                <input type="date" name="appointmentDate"
                                    id="editAppointmentDate" class="form-control" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Appointment Time</label>

                                <input type="time" name="appointmentTime"
                                    id="editAppointmentTime" class="form-control" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Appointment Type</label>

                                <select name="appointmentType" id="editAppointmentType"
                                    class="form-select" required>
                                    <option value="NEW_VISIT">New Visit</option>
                                    <option value="FOLLOW_UP">Follow Up</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Status</label>

                                <select name="status" id="editAppointmentStatus"
                                    class="form-select" required>
                                    <option value="BOOKED">Booked</option>
                                    <option value="COMPLETED">Completed</option>
                                    <option value="CANCELLED">Cancelled</option>
                                    <option value="NO_SHOW">No Show</option>
                                </select>
                            </div>

                            <div class="col-12">
                                <label class="form-label">Reason for Visit</label>

                                <textarea name="reason" id="editAppointmentReason"
                                    class="form-control" rows="3" maxlength="255"></textarea>
                            </div>

                        </div>

                        <div class="modal-footer px-0 pb-0">

                            <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">Cancel</button>

                            <button type="submit" class="btn btn-primary">
                                Update Appointment
                            </button>

                        </div>

                    </form>

                </div>
            </div>
        </div>
    </div>


    <!-- View Appointment Modal -->
    <div class="modal fade" id="viewAppointmentModal" tabindex="-1"
        aria-labelledby="viewAppointmentModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="viewAppointmentModalLabel">
                            Appointment Details
                        </h5>
                        <p class="modal-subtitle">
                            Complete appointment information.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Appointment ID</label>
                            <p id="viewAppointmentId" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Patient</label>
                            <p id="viewAppointmentPatient" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Doctor</label>
                            <p id="viewAppointmentDoctor" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Date</label>
                            <p id="viewAppointmentDate" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Time</label>
                            <p id="viewAppointmentTime" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Type</label>
                            <p id="viewAppointmentType" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Status</label>
                            <p id="viewAppointmentStatus" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Reason</label>
                            <p id="viewAppointmentReason" class="form-control-plaintext"></p>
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


    <!-- Delete Appointment Modal -->
    <div class="modal fade" id="deleteAppointmentModal" tabindex="-1"
        aria-labelledby="deleteAppointmentModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title" id="deleteAppointmentModalLabel">
                        Delete Appointment
                    </h5>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">
                    Are you sure you want to delete the appointment for
                    <strong id="deleteAppointmentPatient"></strong>?

                    <p class="text-danger mt-2 mb-0">
                        This action cannot be undone.
                    </p>
                </div>

                <div class="modal-footer">

                    <button type="button" class="btn btn-secondary"
                        data-bs-dismiss="modal">Cancel</button>

                    <form action="${pageContext.request.contextPath}/admin/appointments/delete"
                        method="post">

                        <input type="hidden" name="appointmentId"
                            id="deleteAppointmentId">

                        <button type="submit" class="btn btn-danger">
                            Delete Appointment
                        </button>

                    </form>

                </div>

            </div>
        </div>
    </div>


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>

        // Search and status filter
        function filterAppointments() {

            const searchValue = document.getElementById("appointmentSearch")
                .value.toLowerCase();

            const statusValue = document.getElementById("statusFilter")
                .value.toLowerCase();

            const rows = document.querySelectorAll("#appointmentsTable tbody tr");

            rows.forEach(function (row) {

                const rowText = row.textContent.toLowerCase();
                const statusBadge = row.querySelector(".badge-status");

                const rowStatus = statusBadge
                    ? statusBadge.className.toLowerCase()
                    : "";

                const matchesSearch = rowText.includes(searchValue);

                const matchesStatus = statusValue === "" ||
                    rowStatus.includes("status-" + statusValue);

                row.style.display =
                    matchesSearch && matchesStatus ? "" : "none";
            });
        }

        document.getElementById("appointmentSearch")
            .addEventListener("keyup", filterAppointments);

        document.getElementById("statusFilter")
            .addEventListener("change", filterAppointments);


        // Edit appointment modal
        document.getElementById("editAppointmentModal")
            .addEventListener("show.bs.modal", function (event) {

                const button = event.relatedTarget;

                document.getElementById("editAppointmentId").value =
                    button.dataset.id || "";

                document.getElementById("editPatientId").value =
                    button.dataset.patientId || "";

                document.getElementById("editDoctorId").value =
                    button.dataset.doctorId || "";

                document.getElementById("editAppointmentDate").value =
                    button.dataset.date || "";

                document.getElementById("editAppointmentTime").value =
                    (button.dataset.time || "").substring(0, 5);

                document.getElementById("editAppointmentType").value =
                    button.dataset.type || "NEW_VISIT";

                document.getElementById("editAppointmentStatus").value =
                    button.dataset.status || "BOOKED";

                document.getElementById("editAppointmentReason").value =
                    button.dataset.reason || "";
            });


        // View appointment modal
        document.getElementById("viewAppointmentModal")
            .addEventListener("show.bs.modal", function (event) {

                const button = event.relatedTarget;

                document.getElementById("viewAppointmentId").textContent =
                    button.dataset.id || "—";

                document.getElementById("viewAppointmentPatient").textContent =
                    button.dataset.patient || "—";

                document.getElementById("viewAppointmentDoctor").textContent =
                    button.dataset.doctor || "—";

                document.getElementById("viewAppointmentDate").textContent =
                    button.dataset.date || "—";

                document.getElementById("viewAppointmentTime").textContent =
                    button.dataset.time || "—";

                document.getElementById("viewAppointmentType").textContent =
                    button.dataset.type || "—";

                document.getElementById("viewAppointmentStatus").textContent =
                    button.dataset.status || "—";

                document.getElementById("viewAppointmentReason").textContent =
                    button.dataset.reason || "—";
            });


        // Delete appointment modal
        document.getElementById("deleteAppointmentModal")
            .addEventListener("show.bs.modal", function (event) {

                const button = event.relatedTarget;

                document.getElementById("deleteAppointmentId").value =
                    button.dataset.id || "";

                document.getElementById("deleteAppointmentPatient").textContent =
                    button.dataset.patient || "";
            });


        // Sidebar toggle
        function toggleSidebar() {
            document.getElementById("appSidebar").classList.toggle("show");
        }

    </script>

</body>
</html>
