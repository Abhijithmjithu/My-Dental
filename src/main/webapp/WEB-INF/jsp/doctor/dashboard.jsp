
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/doctor/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Doctor Dashboard | MY DENTAL</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/doctor/dashboard.css">
</head>

<body>

<%@ include file="../includes/doctor/navbar.jsp" %>

<div class="app-layout">

    <%@ include file="../includes/doctor/sidebar.jsp" %>

    <main class="app-main">

        <!-- Welcome Section -->
        <div class="doctor-welcome">
            <div>
                <h2>
                    Welcome,
                    Dr. <c:out value="${doctor.doctorName}" />
                </h2>
                <p>Here is your daily clinic overview.</p>
            </div>

            <div class="doctor-date">
                <i class="bi bi-calendar3"></i>
                <c:out value="${todayDate}" />
            </div>
        </div>


        <!-- Summary Cards -->
        <div class="doctor-summary">

            <div class="doctor-summary-card">
                <div class="doctor-summary-icon">
                    <i class="bi bi-calendar-check"></i>
                </div>
                <div>
                    <p>Today's Appointments</p>
                    <h3>
                        <c:out value="${todayAppointmentsCount != null ? todayAppointmentsCount : 0}" />
                    </h3>
                </div>
            </div>

            <div class="doctor-summary-card">
                <div class="doctor-summary-icon patients-icon">
                    <i class="bi bi-people"></i>
                </div>
                <div>
                    <p>Total Patients</p>
                    <h3>
                        <c:out value="${totalPatients != null ? totalPatients : 0}" />
                    </h3>
                </div>
            </div>

            <div class="doctor-summary-card">
                <div class="doctor-summary-icon completed-icon">
                    <i class="bi bi-check-circle"></i>
                </div>
                <div>
                    <p>Completed Consultations</p>
                    <h3>
                        <c:out value="${completedConsultationsCount != null ? completedConsultationsCount : 0}" />
                    </h3>
                </div>
            </div>

            <div class="doctor-summary-card">
                <div class="doctor-summary-icon pending-icon">
                    <i class="bi bi-clock-history"></i>
                </div>
                <div>
                    <p>Pending Appointments</p>
                    <h3>
                        <c:out value="${pendingAppointmentsCount != null ? pendingAppointmentsCount : 0}" />
                    </h3>
                </div>
            </div>

        </div>


        <!-- Today's Appointments -->
        <div class="card doctor-appointments-card">

            <div class="card-header doctor-card-header">

                <div>
                    <h5>Today's Appointments</h5>
                    <p>Your scheduled patient appointments</p>
                </div>

                <a href="${pageContext.request.contextPath}/doctor/appointments"
                   class="doctor-view-all">
                    View All <i class="bi bi-arrow-right"></i>
                </a>

            </div>

            <div class="card-body">

                <div class="table-responsive">

                    <table class="table align-middle doctor-table">

                        <thead>
                            <tr>
                                <th>Patient</th>
                                <th>Time</th>
                                <th>Type</th>
                                <th>Reason</th>
                                <th>Status</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="appointment" items="${todayAppointments}">

                                <tr>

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
                                                <c:when test="${appointment.status == 'BOOKED'}">
                                                    Booked
                                                </c:when>
                                                <c:when test="${appointment.status == 'COMPLETED'}">
                                                    Completed
                                                </c:when>
                                                <c:when test="${appointment.status == 'CANCELLED'}">
                                                    Cancelled
                                                </c:when>
                                                <c:when test="${appointment.status == 'NO_SHOW'}">
                                                    No Show
                                                </c:when>
                                                <c:otherwise>
                                                    <c:out value="${appointment.status}" />
                                                </c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>

                                </tr>

                            </c:forEach>

                            <c:if test="${empty todayAppointments}">
                                <tr>
                                    <td colspan="5" class="text-center py-4">
                                        No appointments scheduled for today.
                                    </td>
                                </tr>
                            </c:if>

                        </tbody>

                    </table>

                </div>

            </div>
        </div>


        <!-- Quick Actions -->
        <div class="doctor-quick-section">

            <h5>Quick Actions</h5>

            <div class="doctor-quick-actions">

                <a href="${pageContext.request.contextPath}/doctor/appointments"
                   class="doctor-quick-card">

                    <div class="quick-icon">
                        <i class="bi bi-calendar2-week"></i>
                    </div>

                    <div>
                        <h6>My Appointments</h6>
                        <p>View your scheduled appointments</p>
                    </div>

                    <i class="bi bi-chevron-right quick-arrow"></i>
                </a>


                <a href="${pageContext.request.contextPath}/doctor/consultations"
                   class="doctor-quick-card">

                    <div class="quick-icon">
                        <i class="bi bi-clipboard2-pulse"></i>
                    </div>

                    <div>
                        <h6>Consultations</h6>
                        <p>Record patient consultation details</p>
                    </div>

                    <i class="bi bi-chevron-right quick-arrow"></i>
                </a>


                <a href="${pageContext.request.contextPath}/doctor/prescriptions"
                   class="doctor-quick-card">

                    <div class="quick-icon">
                        <i class="bi bi-prescription2"></i>
                    </div>

                    <div>
                        <h6>Prescriptions</h6>
                        <p>Manage patient medicine prescriptions</p>
                    </div>

                    <i class="bi bi-chevron-right quick-arrow"></i>
                </a>

            </div>

        </div>

        <%@ include file="../includes/footer.jsp" %>

    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    function toggleSidebar() {
        document.getElementById("appSidebar").classList.toggle("show");
    }
</script>

</body>
</html>
