
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/admin/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Doctors | MY DENTAL</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
        rel="stylesheet">

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/admin/doctors.css">

</head>

<body>

    <%@ include file="../includes/admin/navbar.jsp" %>

    <div class="app-layout">

        <%@ include file="../includes/admin/sidebar.jsp" %>

        <main class="app-main">

            <!-- PAGE HEADER -->
            <div class="page-header">

                <div>
                    <h2>Doctors</h2>
                    <p class="page-subtitle">
                        Manage clinic doctors and their details.
                    </p>
                </div>

                <button class="btn btn-primary"
                    data-bs-toggle="modal"
                    data-bs-target="#doctorModal"
                    onclick="openAddDoctorModal()">

                    <i class="bi bi-plus-lg"></i> Add Doctor

                </button>

            </div>


            <!-- MESSAGES -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show">
                    <c:out value="${successMessage}"/>
                    <button type="button" class="btn-close"
                        data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show">
                    <c:out value="${errorMessage}"/>
                    <button type="button" class="btn-close"
                        data-bs-dismiss="alert"></button>
                </div>
            </c:if>


            <!-- SUMMARY -->
            <div class="doctor-summary">

                <div class="doctor-summary-icon">
                    <i class="bi bi-person-badge"></i>
                </div>

                <div>
                    <p>Total Doctors</p>
                    <h3><c:out value="${totalDoctors}" default="0"/></h3>
                </div>

            </div>


            <!-- DOCTORS LIST -->
            <div class="card doctor-list-card">

                <div class="card-header doctor-card-header">

                    <div>
                        <h5>Doctor Details</h5>
                        <p>View and manage registered doctors</p>
                    </div>

                    <div class="doctor-search">
                        <i class="bi bi-search"></i>

                        <input type="text"
                            id="doctorSearch"
                            class="form-control"
                            placeholder="Search doctors...">
                    </div>

                </div>


                <div class="card-body">

                    <div class="table-responsive">

                        <table class="table align-middle doctor-table"
                            id="doctorsTable">

                            <thead>
                                <tr>
                                    <th>Doctor</th>
                                    <th>Specialization</th>
                                    <th>Qualification</th>
                                    <th>Experience</th>
                                    <th>Consultation Fee</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="doctor" items="${doctors}">

                                    <tr>

                                        <td>
                                            <div class="doctor-info">

                                                <div class="doctor-avatar">
                                                    <i class="bi bi-person"></i>
                                                </div>

                                                <div>
                                                    <strong>
                                                        <c:out value="${doctor.doctorName}"/>
                                                    </strong>

                                                    <small>
                                                        <c:out value="${doctor.email}"/>
                                                    </small>
                                                </div>

                                            </div>
                                        </td>

                                        <td>
                                            <c:out value="${doctor.specialization}"/>
                                        </td>

                                        <td>
                                            <c:out value="${doctor.qualification}"/>
                                        </td>

                                        <td>
                                            <c:out value="${doctor.experience}"/> Years
                                        </td>

                                        <td class="fee-amount">
                                            ₹<c:out value="${doctor.consultationFee}"/>
                                        </td>

                                        <td>

                                            <button type="button"
                                                class="action-btn edit-btn"
                                                title="Edit"
                                                data-bs-toggle="modal"
                                                data-bs-target="#doctorModal"
                                                data-id="<c:out value='${doctor.doctorId}'/>"
                                                data-name="<c:out value='${doctor.doctorName}'/>"
                                                data-email="<c:out value='${doctor.email}'/>"
                                                data-phone="<c:out value='${doctor.phone}'/>"
                                                data-qualification="<c:out value='${doctor.qualification}'/>"
                                                data-specialization="<c:out value='${doctor.specialization}'/>"
                                                data-experience="<c:out value='${doctor.experience}'/>"
                                                data-fee="<c:out value='${doctor.consultationFee}'/>"
                                                onclick="openEditDoctorModal(this)">

                                                <i class="bi bi-pencil-square"></i>

                                            </button>


                                            <button type="button"
                                                class="action-btn delete-btn"
                                                title="Delete"
                                                data-bs-toggle="modal"
                                                data-bs-target="#deleteDoctorModal"
                                                data-id="<c:out value='${doctor.doctorId}'/>"
                                                data-name="<c:out value='${doctor.doctorName}'/>"
                                                onclick="openDeleteDoctorModal(this)">

                                                <i class="bi bi-trash"></i>

                                            </button>

                                        </td>

                                    </tr>

                                </c:forEach>


                                <c:if test="${empty doctors}">

                                    <tr>
                                        <td colspan="6" class="text-center py-4">
                                            No doctors registered yet.
                                        </td>
                                    </tr>

                                </c:if>

                            </tbody>

                        </table>

                    </div>


                    <div class="doctor-table-footer">
                        <span>
                            Total: <c:out value="${totalDoctors}" default="0"/> doctors
                        </span>
                    </div>

                </div>

            </div>

			<%@ include file="../includes/footer.jsp" %>
			</main>
    </div>


    <!-- ADD / EDIT DOCTOR MODAL -->
    <div class="modal fade" id="doctorModal" tabindex="-1"
        aria-labelledby="doctorModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">

            <div class="modal-content">

                <div class="modal-header">

                    <div>
                        <h5 class="modal-title" id="doctorModalLabel">
                            Add New Doctor
                        </h5>

                        <p class="modal-subtitle">
                            Enter the doctor's professional details.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal"></button>

                </div>


                <div class="modal-body">

                    <form id="doctorForm" method="post"
                        action="${pageContext.request.contextPath}/admin/doctors/save">

                        <input type="hidden" name="doctorId" id="doctorId">

                        <div class="row g-3">

                            <div class="col-md-6 login-field">
                                <label class="form-label">Username <span class="required">*</span></label>
                                <input type="text" class="form-control" name="username" id="username"
                                    maxlength="50" autocomplete="off" placeholder="Login username" required>
                            </div>

                            <div class="col-md-6 login-field">
                                <label class="form-label">Password <span class="required">*</span></label>
                                <input type="password" class="form-control" name="password" id="password"
                                    minlength="8" maxlength="72" autocomplete="new-password"
                                    placeholder="At least 8 characters" required>
                            </div>

                            <div class="col-md-6">

                                <label class="form-label">
                                    Doctor Name <span class="required">*</span>
                                </label>

                                <input type="text"
                                    class="form-control"
                                    name="doctorName"
                                    id="doctorName"
                                    maxlength="100"
                                    placeholder="Enter doctor name"
                                    required>

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Email
                                </label>

                                <input type="email"
                                    class="form-control"
                                    name="email"
                                    id="email"
                                    maxlength="100"
                                    placeholder="Enter email address">

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Phone Number <span class="required">*</span>
                                </label>

                                <input type="tel"
                                    class="form-control"
                                    name="phone"
                                    id="phone"
                                    maxlength="15"
                                    placeholder="Enter phone number"
                                    required>

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Qualification
                                </label>

                                <input type="text"
                                    class="form-control"
                                    name="qualification"
                                    id="qualification"
                                    maxlength="100"
                                    placeholder="e.g. BDS, MDS">

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Specialization
                                </label>

                                <input type="text"
                                    class="form-control"
                                    name="specialization"
                                    id="specialization"
                                    maxlength="100"
                                    placeholder="Enter specialization">

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Experience (Years)
                                </label>

                                <input type="number"
                                    class="form-control"
                                    name="experience"
                                    id="experience"
                                    min="0"
                                    step="1"
                                    value="0"
                                    placeholder="Enter experience">

                            </div>


                            <div class="col-md-6">

                                <label class="form-label">
                                    Consultation Fee (₹)
                                </label>

                                <input type="number"
                                    class="form-control"
                                    name="consultationFee"
                                    id="consultationFee"
                                    min="0"
                                    step="0.01"
                                    value="0.00"
                                    placeholder="Enter consultation fee">

                            </div>

                        </div>


                        <div class="doctor-form-note">
                            <i class="bi bi-info-circle"></i>
                            A doctor login account will also be created by the Admin.
                        </div>


                        <div class="modal-footer px-0 pb-0">

                            <button type="button"
                                class="btn btn-secondary"
                                data-bs-dismiss="modal">
                                Cancel
                            </button>

                            <button type="submit"
                                class="btn btn-primary"
                                id="doctorSubmitButton">

                                <i class="bi bi-plus-lg"></i>
                                Add Doctor

                            </button>

                        </div>

                    </form>

                </div>

            </div>

        </div>

    </div>


    <!-- DELETE DOCTOR MODAL -->
    <div class="modal fade" id="deleteDoctorModal" tabindex="-1"
        aria-labelledby="deleteDoctorModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-dialog-centered">

            <div class="modal-content">

                <div class="modal-header">

                    <h5 class="modal-title" id="deleteDoctorModalLabel">
                        Confirm Delete
                    </h5>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal"></button>

                </div>


                <div class="modal-body">

                    Are you sure you want to delete
                    <strong id="deleteDoctorName"></strong>?

                    <p class="text-danger mt-2 mb-0">
                        This action cannot be undone.
                    </p>

                </div>


                <div class="modal-footer">

                    <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">
                        Cancel
                    </button>

                    <form method="post"
                        action="${pageContext.request.contextPath}/admin/doctors/delete">

                        <input type="hidden" name="doctorId"
                            id="deleteDoctorId">

                        <button type="submit" class="btn btn-danger">
                            <i class="bi bi-trash"></i> Delete Doctor
                        </button>

                    </form>

                </div>

            </div>

        </div>

    </div>


    <!-- SCRIPTS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>

        // Search doctors
        document.getElementById("doctorSearch").addEventListener(
            "keyup", function () {

                const searchValue = this.value.toLowerCase();

                const rows = document.querySelectorAll(
                    "#doctorsTable tbody tr"
                );

                rows.forEach(function (row) {

                    const rowText = row.textContent.toLowerCase();

                    row.style.display = rowText.includes(searchValue)
                        ? ""
                        : "none";

                });

            }
        );


        // Login fields are used only when adding a doctor
        function toggleLoginFields(isAdding) {
            document.querySelectorAll(".login-field").forEach(function (field) {
                field.classList.toggle("d-none", !isAdding);
                field.querySelector("input").disabled = !isAdding;
            });

            // The users table requires an email for every login
            document.getElementById("email").required = isAdding;
        }


        // Open Add Doctor Modal
        function openAddDoctorModal() {

            document.getElementById("doctorForm").reset();

            document.getElementById("doctorId").value = "";

            document.getElementById("doctorModalLabel").textContent =
                "Add New Doctor";

            document.getElementById("doctorSubmitButton").innerHTML =
                '<i class="bi bi-plus-lg"></i> Add Doctor';

            toggleLoginFields(true);

        }


        // Open Edit Doctor Modal
        function openEditDoctorModal(button) {

            document.getElementById("doctorId").value =
                button.dataset.id;

            document.getElementById("doctorName").value =
                button.dataset.name;

            document.getElementById("email").value =
                button.dataset.email;

            document.getElementById("phone").value =
                button.dataset.phone;

            document.getElementById("qualification").value =
                button.dataset.qualification;

            document.getElementById("specialization").value =
                button.dataset.specialization;

            document.getElementById("experience").value =
                button.dataset.experience;

            document.getElementById("consultationFee").value =
                button.dataset.fee;

            document.getElementById("doctorModalLabel").textContent =
                "Edit Doctor Details";

            document.getElementById("doctorSubmitButton").innerHTML =
                '<i class="bi bi-check-lg"></i> Update Doctor';

            toggleLoginFields(false);

        }


        // Open Delete Doctor Modal
        function openDeleteDoctorModal(button) {

            document.getElementById("deleteDoctorId").value =
                button.dataset.id;

            document.getElementById("deleteDoctorName").textContent =
                button.dataset.name;

        }


        // Sidebar toggle
        function toggleSidebar() {

            document.getElementById("appSidebar").classList.toggle("show");

        }

    </script>

</body>
</html>
