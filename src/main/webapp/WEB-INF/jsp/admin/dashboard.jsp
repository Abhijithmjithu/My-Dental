
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/admin/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | MY DENTAL</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
        rel="stylesheet">

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/admin/dashboard.css">

</head>

<body>

    <%@ include file="../includes/admin/navbar.jsp" %>

    <%@ include file="../includes/admin/sidebar.jsp" %>

    <main class="app-main">

        <!-- PAGE HEADER -->
        <div class="page-header">

            <div>
                <h1>Dashboard</h1>
                <p class="page-subtitle">
                    Welcome back, Admin! Here's what's happening at your clinic today.
                </p>
            </div>

            <div class="dashboard-date">
                <i class="bi bi-calendar3"></i>
                <span id="currentDate"></span>
            </div>

        </div>


        <!-- STATISTICS -->
        <div class="row g-4 mb-4">

            <!-- TOTAL DOCTORS -->
            <div class="col-xl-3 col-md-6">

                <div class="stat-card">

                    <div class="stat-icon">
                        <i class="bi bi-person-badge"></i>
                    </div>

                    <div>
                        <div class="stat-value">
                            <c:out value="${totalDoctors}" default="0"/>
                        </div>

                        <div class="stat-label">Total Doctors</div>
                    </div>

                </div>

            </div>


            <!-- TOTAL PATIENTS -->
            <div class="col-xl-3 col-md-6">

                <div class="stat-card">

                    <div class="stat-icon">
                        <i class="bi bi-people"></i>
                    </div>

                    <div>
                        <div class="stat-value">
                            <c:out value="${totalPatients}" default="0"/>
                        </div>

                        <div class="stat-label">Total Patients</div>
                    </div>

                </div>

            </div>


            <!-- TODAY'S APPOINTMENTS -->
            <div class="col-xl-3 col-md-6">

                <div class="stat-card">

                    <div class="stat-icon">
                        <i class="bi bi-calendar-check"></i>
                    </div>

                    <div>
                        <div class="stat-value">
                            <c:out value="${todayAppointmentsCount}" default="0"/>
                        </div>

                        <div class="stat-label">Today's Appointments</div>
                    </div>

                </div>

            </div>


            <!-- TODAY'S COLLECTION -->
            <div class="col-xl-3 col-md-6">

                <div class="stat-card">

                    <div class="stat-icon">
                        <i class="bi bi-currency-rupee"></i>
                    </div>

                    <div>
                        <div class="stat-value">
                            ₹<c:out value="${todayCollection}" default="0.00"/>
                        </div>

                        <div class="stat-label">Today's Collection</div>
                    </div>

                </div>

            </div>

        </div>


        <!-- SECOND ROW -->
        <div class="row g-4 mb-4">

            <!-- TODAY'S APPOINTMENTS -->
            <div class="col-lg-8">

                <div class="card h-100">

                    <div class="card-header">

                        <h3>
                            <i class="bi bi-calendar-event me-2"></i>
                            Today's Appointments
                        </h3>

                        <a href="${pageContext.request.contextPath}/admin/appointments"
                           class="btn btn-primary btn-sm">
                            View All
                        </a>

                    </div>


                    <div class="table-responsive">

                        <table class="table">

                            <thead>
                                <tr>
                                    <th>Patient</th>
                                    <th>Doctor</th>
                                    <th>Time</th>
                                    <th>Status</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="appointment"
                                    items="${todayAppointments}">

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
                                            <c:out value="${appointment.appointmentTime}"/>
                                        </td>

                                        <td>
                                            <span class="badge-status status-${appointment.status}">
                                                <c:out value="${appointment.status}"/>
                                            </span>
                                        </td>

                                    </tr>

                                </c:forEach>


                                <c:if test="${empty todayAppointments}">

                                    <tr>
                                        <td colspan="4" class="text-center py-4">
                                            No appointments scheduled for today.
                                        </td>
                                    </tr>

                                </c:if>

                            </tbody>

                        </table>

                    </div>

                </div>

            </div>


            <!-- QUICK ACTIONS -->
            <div class="col-lg-4">

                <div class="card h-100">

                    <div class="card-header">
                        <h3>Quick Actions</h3>
                    </div>

                    <div class="quick-actions">

                        <a href="${pageContext.request.contextPath}/admin/patients"
                           class="quick-action-item">

                            <div class="quick-action-icon">
                                <i class="bi bi-person-plus"></i>
                            </div>

                            <div>
                                <strong>Add Patient</strong>
                                <small>Register a new patient</small>
                            </div>

                            <i class="bi bi-chevron-right ms-auto"></i>

                        </a>


                        <a href="${pageContext.request.contextPath}/admin/doctors"
                           class="quick-action-item">

                            <div class="quick-action-icon">
                                <i class="bi bi-person-badge"></i>
                            </div>

                            <div>
                                <strong>Add Doctor</strong>
                                <small>Register a new doctor</small>
                            </div>

                            <i class="bi bi-chevron-right ms-auto"></i>

                        </a>


                        <a href="${pageContext.request.contextPath}/admin/appointments"
                           class="quick-action-item">

                            <div class="quick-action-icon">
                                <i class="bi bi-calendar-plus"></i>
                            </div>

                            <div>
                                <strong>New Appointment</strong>
                                <small>Schedule an appointment</small>
                            </div>

                            <i class="bi bi-chevron-right ms-auto"></i>

                        </a>


                        <a href="${pageContext.request.contextPath}/admin/bills"
                           class="quick-action-item">

                            <div class="quick-action-icon">
                                <i class="bi bi-receipt"></i>
                            </div>

                            <div>
                                <strong>Generate Bill</strong>
                                <small>Create a patient bill</small>
                            </div>

                            <i class="bi bi-chevron-right ms-auto"></i>

                        </a>

                    </div>

                </div>

            </div>

        </div>


        <!-- RECENT PATIENTS -->
        <div class="card">

            <div class="card-header">

                <h3>
                    <i class="bi bi-people me-2"></i>
                    Recently Registered Patients
                </h3>

                <a href="${pageContext.request.contextPath}/admin/patients"
                   class="btn btn-primary btn-sm">
                    View All Patients
                </a>

            </div>


            <div class="table-responsive">

                <table class="table">

                    <thead>
                        <tr>
                            <th>Patient Name</th>
                            <th>Phone Number</th>
                            <th>Email</th>
                            <th>Registration Date</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach var="patient" items="${recentPatients}">

                            <tr>

                                <td>
                                    <strong>
                                        <c:out value="${patient.patientName}"/>
                                    </strong>
                                </td>

                                <td>
                                    <c:out value="${patient.phone}"/>
                                </td>

                                <td>
                                    <c:out value="${patient.email}"/>
                                </td>

                                <td>
                                    <c:out value="${patient.registrationDate}"/>
                                </td>

                            </tr>

                        </c:forEach>


                        <c:if test="${empty recentPatients}">

                            <tr>
                                <td colspan="4" class="text-center py-4">
                                    No patients registered yet.
                                </td>
                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>

        </div>

    </main>


    <%@ include file="../includes/footer.jsp" %>


    <!-- SIDEBAR AND DATE SCRIPT -->
    <script>

        function toggleSidebar() {
            document.getElementById("appSidebar").classList.toggle("show");
        }

        const today = new Date();

        document.getElementById("currentDate").textContent =
            today.toLocaleDateString("en-IN", {
                day: "2-digit",
                month: "short",
                year: "numeric"
            });

    </script>

</body>
</html>
