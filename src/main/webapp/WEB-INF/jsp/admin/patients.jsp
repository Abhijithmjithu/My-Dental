
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/admin/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Patients | MY DENTAL</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/admin/patients.css">
</head>

<body>

    <%@ include file="../includes/admin/navbar.jsp"%>

    <div class="app-layout">

        <%@ include file="../includes/admin/sidebar.jsp"%>

        <main class="app-main">

            <div class="page-header">
                <div>
                    <h2>Patients</h2>
                    <p class="page-subtitle">Manage patient information and records.</p>
                </div>

                <button class="btn btn-primary" data-bs-toggle="modal"
                    data-bs-target="#addPatientModal">
                    <i class="bi bi-plus-lg"></i> Add Patient
                </button>
            </div>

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

            <!-- Summary -->
            <div class="patient-summary">
                <div class="patient-summary-icon">
                    <i class="bi bi-people"></i>
                </div>
                <div>
                    <p>Total Patients</p>
                    <h3>${totalPatients}</h3>
                </div>
            </div>

            <!-- Patient List -->
            <div class="card patient-list-card">

                <div class="card-header patient-card-header">
                    <div>
                        <h5>Patient Details</h5>
                        <p>View and manage registered patients</p>
                    </div>

                    <div class="patient-search">
                        <i class="bi bi-search"></i>
                        <input type="text" id="patientSearch"
                            class="form-control" placeholder="Search patients...">
                    </div>
                </div>

                <div class="card-body">

                    <div class="table-responsive">
                        <table class="table align-middle patient-table" id="patientsTable">

                            <thead>
                                <tr>
                                    <th>Patient</th>
                                    <th>Phone Number</th>
                                    <th>Email</th>
                                    <th>Gender</th>
                                    <th>Date of Birth</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="patient" items="${patients}">
                                    <tr>
                                        <td>
                                            <div class="patient-info">
                                                <div class="patient-avatar">
                                                    <c:out value="${patient.patientName.substring(0,1)}"/>
                                                </div>
                                                <div>
                                                    <strong><c:out value="${patient.patientName}"/></strong>
                                                    <small>Patient ID: <c:out value="${patient.patientId}"/></small>
                                                </div>
                                            </div>
                                        </td>

                                        <td><c:out value="${patient.phone}"/></td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty patient.email}">
                                                    <c:out value="${patient.email}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty patient.gender}">
                                                    <c:out value="${patient.gender}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty patient.dateOfBirth}">
                                                    <c:out value="${patient.dateOfBirth}"/>
                                                </c:when>
                                                <c:otherwise>—</c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <button type="button"
                                                class="action-btn view-btn"
                                                title="View"
                                                data-bs-toggle="modal"
                                                data-bs-target="#viewPatientModal"
                                                data-id="<c:out value='${patient.patientId}'/>"
                                                data-name="<c:out value='${patient.patientName}'/>"
                                                data-dob="<c:out value='${patient.dateOfBirth}'/>"
                                                data-gender="<c:out value='${patient.gender}'/>"
                                                data-phone="<c:out value='${patient.phone}'/>"
                                                data-email="<c:out value='${patient.email}'/>"
                                                data-address="<c:out value='${patient.address}'/>"
                                                data-condition="<c:out value='${patient.medicalCondition}'/>"
                                                data-allergies="<c:out value='${patient.allergies}'/>"
                                                data-medication="<c:out value='${patient.currentMedication}'/>"
                                                data-registration="<c:out value='${patient.registrationDate}'/>">
                                                <i class="bi bi-eye"></i>
                                            </button>

                                            <button type="button"
                                                class="action-btn edit-btn"
                                                title="Edit"
                                                data-bs-toggle="modal"
                                                data-bs-target="#editPatientModal"
                                                data-id="<c:out value='${patient.patientId}'/>"
                                                data-name="<c:out value='${patient.patientName}'/>"
                                                data-dob="<c:out value='${patient.dateOfBirth}'/>"
                                                data-gender="<c:out value='${patient.gender}'/>"
                                                data-phone="<c:out value='${patient.phone}'/>"
                                                data-email="<c:out value='${patient.email}'/>"
                                                data-address="<c:out value='${patient.address}'/>"
                                                data-condition="<c:out value='${patient.medicalCondition}'/>"
                                                data-allergies="<c:out value='${patient.allergies}'/>"
                                                data-medication="<c:out value='${patient.currentMedication}'/>">
                                                <i class="bi bi-pencil-square"></i>
                                            </button>

                                            <button type="button"
                                                class="action-btn delete-btn"
                                                title="Delete"
                                                data-bs-toggle="modal"
                                                data-bs-target="#deletePatientModal"
                                                data-id="<c:out value='${patient.patientId}'/>"
                                                data-name="<c:out value='${patient.patientName}'/>">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty patients}">
                                    <tr>
                                        <td colspan="6" class="text-center py-4">
                                            No patients found.
                                        </td>
                                    </tr>
                                </c:if>

                            </tbody>
                        </table>
                    </div>

                    <div class="patient-table-footer">
                        Total patients: ${totalPatients}
                    </div>

                </div>
            </div>

            <%@ include file="../includes/footer.jsp"%>

        </main>
    </div>


    <!-- Add Patient Modal -->
    <div class="modal fade" id="addPatientModal" tabindex="-1"
        aria-labelledby="addPatientModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="addPatientModalLabel">Add New Patient</h5>
                        <p class="modal-subtitle">Enter the patient's personal and medical details.</p>
                    </div>
                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <form action="${pageContext.request.contextPath}/admin/patients/save"
                        method="post">

                        <div class="row g-3">

                            <div class="col-md-6">
                                <label class="form-label">Patient Name</label>
                                <input type="text" name="patientName"
                                    class="form-control" maxlength="100" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Date of Birth</label>
                                <input type="date" name="dateOfBirth"
                                    class="form-control">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Gender</label>
                                <select name="gender" class="form-select">
                                    <option value="">Select Gender</option>
                                    <option value="MALE">Male</option>
                                    <option value="FEMALE">Female</option>
                                    <option value="OTHER">Other</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Phone</label>
                                <input type="tel" name="phone"
                                    class="form-control" maxlength="15" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Email</label>
                                <input type="email" name="email"
                                    class="form-control" maxlength="100">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Address</label>
                                <input type="text" name="address"
                                    class="form-control" maxlength="255">
                            </div>

                            <div class="col-12">
                                <label class="form-label">Medical Condition</label>
                                <textarea name="medicalCondition"
                                    class="form-control" rows="2"></textarea>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Allergies</label>
                                <textarea name="allergies"
                                    class="form-control" rows="2"></textarea>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Current Medication</label>
                                <textarea name="currentMedication"
                                    class="form-control" rows="2"></textarea>
                            </div>

                        </div>

                        <div class="mt-4 text-end">
                            <button type="reset" class="btn btn-secondary">Clear</button>
                            <button type="submit" class="btn btn-primary">Add Patient</button>
                        </div>

                    </form>

                </div>
            </div>
        </div>
    </div>


    <!-- Edit Patient Modal -->
    <div class="modal fade" id="editPatientModal" tabindex="-1"
        aria-labelledby="editPatientModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="editPatientModalLabel">Edit Patient</h5>
                        <p class="modal-subtitle">Update patient information.</p>
                    </div>
                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <form action="${pageContext.request.contextPath}/admin/patients/save"
                        method="post">

                        <input type="hidden" name="patientId" id="editPatientId">

                        <div class="row g-3">

                            <div class="col-md-6">
                                <label class="form-label">Patient Name</label>
                                <input type="text" name="patientName"
                                    id="editPatientName" class="form-control"
                                    maxlength="100" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Date of Birth</label>
                                <input type="date" name="dateOfBirth"
                                    id="editDateOfBirth" class="form-control">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Gender</label>
                                <select name="gender" id="editGender" class="form-select">
                                    <option value="">Select Gender</option>
                                    <option value="MALE">Male</option>
                                    <option value="FEMALE">Female</option>
                                    <option value="OTHER">Other</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Phone</label>
                                <input type="tel" name="phone" id="editPhone"
                                    class="form-control" maxlength="15" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Email</label>
                                <input type="email" name="email" id="editEmail"
                                    class="form-control" maxlength="100">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Address</label>
                                <input type="text" name="address" id="editAddress"
                                    class="form-control" maxlength="255">
                            </div>

                            <div class="col-12">
                                <label class="form-label">Medical Condition</label>
                                <textarea name="medicalCondition" id="editMedicalCondition"
                                    class="form-control" rows="2"></textarea>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Allergies</label>
                                <textarea name="allergies" id="editAllergies"
                                    class="form-control" rows="2"></textarea>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Current Medication</label>
                                <textarea name="currentMedication" id="editCurrentMedication"
                                    class="form-control" rows="2"></textarea>
                            </div>

                        </div>

                        <div class="mt-4 text-end">
                            <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary">Update Patient</button>
                        </div>

                    </form>

                </div>
            </div>
        </div>
    </div>


    <!-- View Patient Modal -->
    <div class="modal fade" id="viewPatientModal" tabindex="-1"
        aria-labelledby="viewPatientModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="viewPatientModalLabel">Patient Details</h5>
                        <p class="modal-subtitle">Complete patient information.</p>
                    </div>
                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Patient ID</label>
                            <p id="viewPatientId" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Patient Name</label>
                            <p id="viewPatientName" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Date of Birth</label>
                            <p id="viewDateOfBirth" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Gender</label>
                            <p id="viewGender" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Phone</label>
                            <p id="viewPhone" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Email</label>
                            <p id="viewEmail" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Address</label>
                            <p id="viewAddress" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Medical Condition</label>
                            <p id="viewMedicalCondition" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Allergies</label>
                            <p id="viewAllergies" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Current Medication</label>
                            <p id="viewCurrentMedication" class="form-control-plaintext"></p>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Registration Date</label>
                            <p id="viewRegistrationDate" class="form-control-plaintext"></p>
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


    <!-- Delete Patient Modal -->
    <div class="modal fade" id="deletePatientModal" tabindex="-1"
        aria-labelledby="deletePatientModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title" id="deletePatientModalLabel">Delete Patient</h5>
                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">
                    Are you sure you want to delete
                    <strong id="deletePatientName"></strong>?
                    <p class="text-danger mt-2 mb-0">
                        This action cannot be undone.
                    </p>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary"
                        data-bs-dismiss="modal">Cancel</button>

                    <form action="${pageContext.request.contextPath}/admin/patients/delete"
                        method="post">
                        <input type="hidden" name="patientId" id="deletePatientId">
                        <button type="submit" class="btn btn-danger">Delete Patient</button>
                    </form>
                </div>

            </div>
        </div>
    </div>


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // Search patients
        document.getElementById("patientSearch").addEventListener("keyup", function () {
            const searchValue = this.value.toLowerCase();
            const rows = document.querySelectorAll("#patientsTable tbody tr");

            rows.forEach(function (row) {
                row.style.display = row.textContent.toLowerCase().includes(searchValue)
                    ? ""
                    : "none";
            });
        });

        // Edit patient
        document.getElementById("editPatientModal").addEventListener("show.bs.modal", function (event) {
            const button = event.relatedTarget;

            document.getElementById("editPatientId").value = button.dataset.id || "";
            document.getElementById("editPatientName").value = button.dataset.name || "";
            document.getElementById("editDateOfBirth").value = button.dataset.dob || "";
            document.getElementById("editGender").value = button.dataset.gender || "";
            document.getElementById("editPhone").value = button.dataset.phone || "";
            document.getElementById("editEmail").value = button.dataset.email || "";
            document.getElementById("editAddress").value = button.dataset.address || "";
            document.getElementById("editMedicalCondition").value = button.dataset.condition || "";
            document.getElementById("editAllergies").value = button.dataset.allergies || "";
            document.getElementById("editCurrentMedication").value = button.dataset.medication || "";
        });

        // View patient
        document.getElementById("viewPatientModal").addEventListener("show.bs.modal", function (event) {
            const button = event.relatedTarget;

            document.getElementById("viewPatientId").textContent = button.dataset.id || "—";
            document.getElementById("viewPatientName").textContent = button.dataset.name || "—";
            document.getElementById("viewDateOfBirth").textContent = button.dataset.dob || "—";
            document.getElementById("viewGender").textContent = button.dataset.gender || "—";
            document.getElementById("viewPhone").textContent = button.dataset.phone || "—";
            document.getElementById("viewEmail").textContent = button.dataset.email || "—";
            document.getElementById("viewAddress").textContent = button.dataset.address || "—";
            document.getElementById("viewMedicalCondition").textContent = button.dataset.condition || "—";
            document.getElementById("viewAllergies").textContent = button.dataset.allergies || "—";
            document.getElementById("viewCurrentMedication").textContent = button.dataset.medication || "—";
            document.getElementById("viewRegistrationDate").textContent = button.dataset.registration || "—";
        });

        // Delete patient
        document.getElementById("deletePatientModal").addEventListener("show.bs.modal", function (event) {
            const button = event.relatedTarget;

            document.getElementById("deletePatientId").value = button.dataset.id || "";
            document.getElementById("deletePatientName").textContent = button.dataset.name || "";
        });

        // Sidebar toggle
        function toggleSidebar() {
            document.getElementById("appSidebar").classList.toggle("show");
        }
    </script>

</body>
</html>
