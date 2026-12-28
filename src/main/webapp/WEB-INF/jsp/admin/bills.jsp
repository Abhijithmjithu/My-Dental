
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="../includes/admin/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Bills | MY DENTAL</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/css/admin/bills.css">
</head>

<body>

    <%@ include file="../includes/admin/navbar.jsp"%>

    <div class="app-layout">

        <%@ include file="../includes/admin/sidebar.jsp"%>

        <main class="app-main">

            <!-- Page Header -->
            <div class="page-header">
                <div>
                    <h2>Bills</h2>
                    <p class="page-subtitle">
                        Manage patient bills and outstanding balances.
                    </p>
                </div>

                <button class="btn btn-primary" data-bs-toggle="modal"
                    data-bs-target="#addBillModal">
                    <i class="bi bi-plus-lg"></i> Generate Bill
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
            <div class="bill-summary">

                <div class="bill-summary-card">
                    <div class="bill-summary-icon">
                        <i class="bi bi-receipt"></i>
                    </div>
                    <div>
                        <p>Total Bills</p>
                        <h3>${totalBills}</h3>
                    </div>
                </div>

                <div class="bill-summary-card">
                    <div class="bill-summary-icon paid-icon">
                        <i class="bi bi-check-circle"></i>
                    </div>
                    <div>
                        <p>Paid Bills</p>
                        <h3>${paidBills}</h3>
                    </div>
                </div>

                <div class="bill-summary-card">
                    <div class="bill-summary-icon partial-icon">
                        <i class="bi bi-clock-history"></i>
                    </div>
                    <div>
                        <p>Partially Paid</p>
                        <h3>${partialBills}</h3>
                    </div>
                </div>

                <div class="bill-summary-card">
                    <div class="bill-summary-icon unpaid-icon">
                        <i class="bi bi-exclamation-circle"></i>
                    </div>
                    <div>
                        <p>Unpaid Bills</p>
                        <h3>${unpaidBills}</h3>
                    </div>
                </div>

            </div>

            <!-- Bills Table -->
            <div class="card bill-list-card">

                <div class="card-header bill-card-header">

                    <div>
                        <h5>Bill Records</h5>
                        <p>View patient billing information and payment balances</p>
                    </div>

                    <div class="bill-filters">

                        <div class="bill-search">
                            <i class="bi bi-search"></i>
                            <input type="text" id="billSearch"
                                class="form-control"
                                placeholder="Search bills...">
                        </div>

                        <select class="form-select" id="billStatusFilter">
                            <option value="">All Status</option>
                            <option value="PAID">Paid</option>
                            <option value="PARTIAL">Partial</option>
                            <option value="UNPAID">Unpaid</option>
                        </select>

                    </div>

                </div>

                <div class="card-body">

                    <div class="table-responsive">

                        <table class="table align-middle bill-table" id="billsTable">

                            <thead>
                                <tr>
                                    <th>Bill ID</th>
                                    <th>Patient</th>
                                    <th>Date</th>
                                    <th>Description</th>
                                    <th>Quantity</th>
                                    <th>Total Amount</th>
                                    <th>Paid Amount</th>
                                    <th>Balance</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="billRow" items="${billRows}">
                                    <tr>

                                        <td>
                                            <strong>
                                                <c:out value="${billRow.bill.billId}"/>
                                            </strong>
                                        </td>

                                        <td>
                                            <c:out value="${billRow.bill.patient.patientName}"/>
                                        </td>

                                        <td>
                                            <c:out value="${billRow.bill.billDate}"/>
                                        </td>

                                        <td>
                                            <c:out value="${billRow.bill.description}"/>
                                        </td>

                                        <td>
                                            <c:out value="${billRow.bill.quantity}"/>
                                        </td>

                                        <td>
                                            ₹<c:out value="${billRow.bill.totalAmount}"/>
                                        </td>

                                        <td>
                                            ₹<c:out value="${billRow.paidAmount}"/>
                                        </td>

                                        <td>
                                            ₹<c:out value="${billRow.balance}"/>
                                        </td>

                                        <td>
                                            <span class="badge-status status-${billRow.bill.status}">
                                                <c:out value="${billRow.bill.status}"/>
                                            </span>
                                        </td>

                                        <td>
                                            <button type="button"
                                                class="action-btn view-btn"
                                                title="View Bill"
                                                data-bs-toggle="modal"
                                                data-bs-target="#viewBillModal"
                                                data-id="<c:out value='${billRow.bill.billId}'/>"
                                                data-patient="<c:out value='${billRow.bill.patient.patientName}'/>"
                                                data-date="<c:out value='${billRow.bill.billDate}'/>"
                                                data-description="<c:out value='${billRow.bill.description}'/>"
                                                data-quantity="<c:out value='${billRow.bill.quantity}'/>"
                                                data-price="<c:out value='${billRow.bill.price}'/>"
                                                data-total="<c:out value='${billRow.bill.totalAmount}'/>"
                                                data-paid="<c:out value='${billRow.paidAmount}'/>"
                                                data-balance="<c:out value='${billRow.balance}'/>"
                                                data-status="<c:out value='${billRow.bill.status}'/>"
                                                data-consultation="<c:out value='${billRow.bill.consultation.consultationId}'/>">

                                                <i class="bi bi-eye"></i>
                                            </button>
                                        </td>

                                    </tr>
                                </c:forEach>

                                <c:if test="${empty billRows}">
                                    <tr>
                                        <td colspan="10" class="text-center py-4">
                                            No bills found.
                                        </td>
                                    </tr>
                                </c:if>

                            </tbody>

                        </table>

                    </div>

                    <div id="noBillRecords" class="text-center py-4"
                        style="display: none;">
                        <i class="bi bi-search fs-3 text-muted"></i>
                        <p class="text-muted mt-2 mb-0">No matching bills found.</p>
                    </div>

                    <div class="bill-table-footer">
                        Showing ${totalBills} bill records
                    </div>

                </div>
            </div>

            <%@ include file="../includes/footer.jsp"%>

        </main>
    </div>


    <!-- Generate Bill Modal -->
    <div class="modal fade" id="addBillModal" tabindex="-1"
        aria-labelledby="addBillModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-lg modal-dialog-centered">

            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="addBillModalLabel">
                            Generate Bill
                        </h5>
                        <p class="modal-subtitle">
                            Enter the patient billing details.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <form id="addBillForm"
                        method="post"
                        action="${pageContext.request.contextPath}/admin/bills/save">

                        <div class="mb-3">
                            <label class="form-label">
                                Patient <span class="required">*</span>
                            </label>

                            <select name="patientId" id="billPatientId"
                                class="form-select" required>
                                <option value="">Select Patient</option>

                                <c:forEach var="patient" items="${patients}">
                                    <option value="${patient.patientId}">
                                        <c:out value="${patient.patientName}"/>
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Consultation</label>

                            <select name="consultationId" class="form-select">
                                <option value="">No Consultation</option>

                                <c:forEach var="consultation" items="${consultations}">
                                    <option value="${consultation.consultationId}">
                                        #<c:out value="${consultation.consultationId}"/>
                                        -
                                        <c:out value="${consultation.patient.patientName}"/>
                                        -
                                        <c:out value="${consultation.consultationDate}"/>
                                    </option>
                                </c:forEach>
                            </select>

                            <small class="text-muted">
                                Select a consultation if this bill is related to one.
                            </small>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">
                                Description <span class="required">*</span>
                            </label>

                            <textarea name="description" class="form-control"
                                rows="2" maxlength="255"
                                placeholder="Enter bill description" required></textarea>
                        </div>

                        <div class="row">

                            <div class="col-md-4 mb-3">
                                <label class="form-label">
                                    Quantity <span class="required">*</span>
                                </label>

                                <input type="number" id="billQuantity"
                                    name="quantity" class="form-control"
                                    min="1" value="1" required>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">
                                    Price per Unit (₹) <span class="required">*</span>
                                </label>

                                <input type="number" id="billPrice"
                                    name="price" class="form-control"
                                    min="0" step="0.01" required>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">
                                    Total Amount (₹)
                                </label>

                                <input type="number" id="billTotal"
                                    name="totalAmount" class="form-control"
                                    min="0" step="0.01" readonly required>
                            </div>

                        </div>

                        <div class="modal-footer px-0 pb-0">

                            <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">Cancel</button>

                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-receipt"></i> Save Bill
                            </button>

                        </div>

                    </form>

                </div>
            </div>
        </div>
    </div>


    <!-- View Bill Modal -->
    <div class="modal fade" id="viewBillModal" tabindex="-1"
        aria-labelledby="viewBillModalLabel" aria-hidden="true">

        <div class="modal-dialog modal-dialog-centered">

            <div class="modal-content">

                <div class="modal-header">
                    <div>
                        <h5 class="modal-title" id="viewBillModalLabel">
                            Bill Details
                        </h5>
                        <p class="modal-subtitle">
                            Complete billing and payment information.
                        </p>
                    </div>

                    <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="modal-body">

                    <div class="row">

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Bill ID</label>
                            <p class="form-control" id="viewBillId"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Bill Date</label>
                            <p class="form-control" id="viewBillDate"></p>
                        </div>

                        <div class="col-12 mb-3">
                            <label class="form-label">Patient</label>
                            <p class="form-control" id="viewBillPatient"></p>
                        </div>

                        <div class="col-12 mb-3">
                            <label class="form-label">Description</label>
                            <p class="form-control" id="viewBillDescription"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Consultation ID</label>
                            <p class="form-control" id="viewBillConsultation"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Quantity</label>
                            <p class="form-control" id="viewBillQuantity"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Price per Unit</label>
                            <p class="form-control" id="viewBillPrice"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Total Amount</label>
                            <p class="form-control" id="viewBillTotal"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Paid Amount</label>
                            <p class="form-control" id="viewBillPaid"></p>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Balance</label>
                            <p class="form-control" id="viewBillBalance"></p>
                        </div>

                        <div class="col-12 mb-3">
                            <label class="form-label">Payment Status</label>
                            <p class="form-control" id="viewBillStatus"></p>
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

        // Search and status filter
        function filterBills() {

            const searchValue = document.getElementById("billSearch")
                .value.toLowerCase();

            const statusValue = document.getElementById("billStatusFilter")
                .value.toLowerCase();

            const rows = document.querySelectorAll("#billsTable tbody tr");

            let visibleCount = 0;

            rows.forEach(function(row) {

                const rowText = row.textContent.toLowerCase();
                const statusCell = row.cells[8];
                const rowStatus = statusCell
                    ? statusCell.textContent.trim().toLowerCase()
                    : "";

                const matchesSearch = rowText.includes(searchValue);

                const matchesStatus = statusValue === "" ||
                    rowStatus === statusValue;

                if (matchesSearch && matchesStatus) {
                    row.style.display = "";
                    visibleCount++;
                } else {
                    row.style.display = "none";
                }

            });

            document.getElementById("noBillRecords").style.display =
                visibleCount === 0 ? "block" : "none";
        }

        document.getElementById("billSearch")
            .addEventListener("keyup", filterBills);

        document.getElementById("billStatusFilter")
            .addEventListener("change", filterBills);


        // Calculate total amount
        function calculateBillTotal() {

            const quantity = Number(
                document.getElementById("billQuantity").value
            );

            const price = Number(
                document.getElementById("billPrice").value
            );

            const total = quantity * price;

            document.getElementById("billTotal").value =
                total.toFixed(2);
        }

        document.getElementById("billQuantity")
            .addEventListener("input", calculateBillTotal);

        document.getElementById("billPrice")
            .addEventListener("input", calculateBillTotal);


        // View bill details
        document.getElementById("viewBillModal")
            .addEventListener("show.bs.modal", function(event) {

                const button = event.relatedTarget;

                document.getElementById("viewBillId").textContent =
                    button.dataset.id || "—";

                document.getElementById("viewBillPatient").textContent =
                    button.dataset.patient || "—";

                document.getElementById("viewBillDate").textContent =
                    button.dataset.date || "—";

                document.getElementById("viewBillDescription").textContent =
                    button.dataset.description || "—";

                document.getElementById("viewBillQuantity").textContent =
                    button.dataset.quantity || "—";

                document.getElementById("viewBillPrice").textContent =
                    button.dataset.price
                        ? "₹" + button.dataset.price
                        : "—";

                document.getElementById("viewBillTotal").textContent =
                    button.dataset.total
                        ? "₹" + button.dataset.total
                        : "—";

                document.getElementById("viewBillPaid").textContent =
                    button.dataset.paid
                        ? "₹" + button.dataset.paid
                        : "₹0.00";

                document.getElementById("viewBillBalance").textContent =
                    button.dataset.balance
                        ? "₹" + button.dataset.balance
                        : "₹0.00";

                document.getElementById("viewBillStatus").textContent =
                    button.dataset.status || "—";

                document.getElementById("viewBillConsultation").textContent =
                    button.dataset.consultation || "—";
            });


        // Sidebar toggle
        function toggleSidebar() {
            document.getElementById("appSidebar").classList.toggle("show");
        }

    </script>

</body>
</html>
