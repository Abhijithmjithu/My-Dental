
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ include file="../includes/admin/auth.jsp" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Payments | MY DENTAL</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin/payments.css">
</head>

<body>

<%@ include file="../includes/admin/navbar.jsp" %>

<div class="app-layout">

    <%@ include file="../includes/admin/sidebar.jsp" %>

    <main class="app-main">

        <div class="page-header">
            <div>
                <h2>Payments</h2>
                <p class="page-subtitle">Record and track patient bill payments.</p>
            </div>

            <button class="btn btn-primary" data-bs-toggle="modal"
                    data-bs-target="#addPaymentModal">
                <i class="bi bi-plus-lg"></i> Record Payment
            </button>
        </div>

        <!-- Messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <c:out value="${successMessage}" />
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <c:out value="${errorMessage}" />
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Summary Cards -->
        <div class="payment-summary">

            <div class="payment-summary-card">
                <div class="payment-summary-icon">
                    <i class="bi bi-wallet2"></i>
                </div>
                <div>
                    <p>Total Payments</p>
                    <h3>₹ <c:out value="${totalAmountCollected != null ? totalAmountCollected : 0}" /></h3>
                </div>
            </div>

            <div class="payment-summary-card">
                <div class="payment-summary-icon cash-icon">
                    <i class="bi bi-cash"></i>
                </div>
                <div>
                    <p>Cash Payments</p>
                    <h3>₹ <c:out value="${cashAmount != null ? cashAmount : 0}" /></h3>
                </div>
            </div>

            <div class="payment-summary-card">
                <div class="payment-summary-icon upi-icon">
                    <i class="bi bi-phone"></i>
                </div>
                <div>
                    <p>UPI Payments</p>
                    <h3>₹ <c:out value="${upiAmount != null ? upiAmount : 0}" /></h3>
                </div>
            </div>

            <div class="payment-summary-card">
                <div class="payment-summary-icon card-icon">
                    <i class="bi bi-credit-card"></i>
                </div>
                <div>
                    <p>Card / Bank Payments</p>
                    <h3>₹ <c:out value="${cardAndBankAmount != null ? cardAndBankAmount : 0}" /></h3>
                </div>
            </div>

        </div>

        <!-- Payment Records -->
        <div class="card payment-list-card">

            <div class="card-header payment-card-header">

                <div>
                    <h5>Payment Records</h5>
                    <p>View all payments received from patients</p>
                </div>

                <div class="payment-filters">

                    <div class="payment-search">
                        <i class="bi bi-search"></i>
                        <input type="text" id="paymentSearch"
                               class="form-control"
                               placeholder="Search payments...">
                    </div>

                    <select class="form-select" id="paymentMethodFilter">
                        <option value="">All Methods</option>
                        <option value="CASH">Cash</option>
                        <option value="UPI">UPI</option>
                        <option value="CARD">Card</option>
                        <option value="BANK_TRANSFER">Bank Transfer</option>
                    </select>

                </div>

            </div>

            <div class="card-body">

                <div class="table-responsive">

                    <table class="table align-middle payment-table" id="paymentsTable">

                        <thead>
                            <tr>
                                <th>Payment ID</th>
                                <th>Patient</th>
                                <th>Bill ID</th>
                                <th>Payment Date</th>
                                <th>Payment Method</th>
                                <th>Amount</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="payment" items="${payments}">
                                <tr>
                                    <td>
                                        <strong>
                                            <c:out value="${payment.paymentId}" />
                                        </strong>
                                    </td>

                                    <td>
                                        <c:out value="${payment.bill.patient.patientName}" />
                                    </td>

                                    <td>
                                        <c:out value="${payment.bill.billId}" />
                                    </td>

                                    <td>
                                        <c:out value="${payment.paymentDate}" />
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${payment.paymentMethod == 'CASH'}">
                                                <span class="payment-method cash">Cash</span>
                                            </c:when>
                                            <c:when test="${payment.paymentMethod == 'UPI'}">
                                                <span class="payment-method upi">UPI</span>
                                            </c:when>
                                            <c:when test="${payment.paymentMethod == 'CARD'}">
                                                <span class="payment-method card">Card</span>
                                            </c:when>
                                            <c:when test="${payment.paymentMethod == 'BANK_TRANSFER'}">
                                                <span class="payment-method bank">Bank Transfer</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="payment-method">
                                                    <c:out value="${payment.paymentMethod}" />
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td class="amount-cell">
                                        ₹ <c:out value="${payment.amount}" />
                                    </td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty payments}">
                                <tr>
                                    <td colspan="6" class="text-center py-4">
                                        No payment records found.
                                    </td>
                                </tr>
                            </c:if>

                        </tbody>

                    </table>

                </div>

                <div class="payment-table-footer">
                    Total records: <c:out value="${totalPayments != null ? totalPayments : 0}" />
                </div>

            </div>
        </div>

        <%@ include file="../includes/footer.jsp" %>

    </main>
</div>


<!-- Record Payment Modal -->
<div class="modal fade" id="addPaymentModal" tabindex="-1"
     aria-labelledby="addPaymentModalLabel" aria-hidden="true">

    <div class="modal-dialog modal-lg modal-dialog-centered">

        <div class="modal-content">

            <div class="modal-header">
                <div>
                    <h5 class="modal-title" id="addPaymentModalLabel">Record Payment</h5>
                    <p class="modal-subtitle">
                        Enter the payment details for an existing bill.
                    </p>
                </div>

                <button type="button" class="btn-close"
                        data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <div class="modal-body">

                <form id="addPaymentForm" method="post"
                      action="${pageContext.request.contextPath}/admin/payments/save">

                    <div class="mb-3">
                        <label class="form-label">Bill <span class="text-danger">*</span></label>

                        <select name="billId" id="paymentBill"
                                class="form-select" required>

                            <option value="">Select Bill</option>

                            <c:forEach var="billOption" items="${payableBills}">
                                <c:if test="${billOption.balance > 0}">
                                    <option value="${billOption.bill.billId}"
                                            data-balance="${billOption.balance}">
                                        Bill #<c:out value="${billOption.bill.billId}" />
                                        -
                                        <c:out value="${billOption.bill.patient.patientName}" />
                                        (Balance: ₹<c:out value="${billOption.balance}" />)
                                    </option>
                                </c:if>
                            </c:forEach>

                        </select>

                        <small id="balanceHelp" class="form-text text-muted">
                            Select a bill to view its outstanding balance.
                        </small>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">
                            Payment Amount <span class="text-danger">*</span>
                        </label>

                        <input type="number" name="amount" id="paymentAmount"
                               class="form-control"
                               min="0.01" step="0.01"
                               placeholder="Enter payment amount"
                               required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">
                            Payment Method <span class="text-danger">*</span>
                        </label>

                        <select name="paymentMethod" class="form-select" required>
                            <option value="">Select Payment Method</option>
                            <option value="CASH">Cash</option>
                            <option value="UPI">UPI</option>
                            <option value="CARD">Card</option>
                            <option value="BANK_TRANSFER">Bank Transfer</option>
                        </select>
                    </div>

                    <div class="d-flex justify-content-end gap-2">
                        <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">
                            Cancel
                        </button>

                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-check-lg"></i> Save Payment
                        </button>
                    </div>

                </form>

            </div>
        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Search and payment method filter
    function filterPayments() {

        const searchValue = document.getElementById("paymentSearch")
            .value.toLowerCase();

        const methodValue = document.getElementById("paymentMethodFilter")
            .value.toLowerCase();

        const rows = document.querySelectorAll("#paymentsTable tbody tr");

        rows.forEach(function(row) {

            const rowText = row.textContent.toLowerCase();

            const matchesSearch = rowText.includes(searchValue);

            const matchesMethod = methodValue === ""
                || rowText.includes(
                    methodValue === "bank_transfer"
                        ? "bank transfer"
                        : methodValue
                );

            row.style.display = matchesSearch && matchesMethod ? "" : "none";
        });
    }

    document.getElementById("paymentSearch")
        .addEventListener("input", filterPayments);

    document.getElementById("paymentMethodFilter")
        .addEventListener("change", filterPayments);


    // Display outstanding balance for selected bill
    const paymentBill = document.getElementById("paymentBill");
    const paymentAmount = document.getElementById("paymentAmount");
    const balanceHelp = document.getElementById("balanceHelp");

    paymentBill.addEventListener("change", function() {

        const selectedOption = this.options[this.selectedIndex];

        if (!this.value) {
            balanceHelp.textContent =
                "Select a bill to view its outstanding balance.";

            paymentAmount.removeAttribute("max");
            return;
        }

        const balance = Number(selectedOption.dataset.balance);

        balanceHelp.textContent =
            "Outstanding balance: ₹" + balance.toFixed(2);

        paymentAmount.max = balance.toFixed(2);
    });


    // Frontend payment validation
    document.getElementById("addPaymentForm")
        .addEventListener("submit", function(event) {

            const selectedOption =
                paymentBill.options[paymentBill.selectedIndex];

            if (!paymentBill.value) {
                event.preventDefault();
                alert("Please select a bill.");
                return;
            }

            const amount = Number(paymentAmount.value);
            const balance = Number(selectedOption.dataset.balance);

            if (amount <= 0 || !Number.isFinite(amount)) {
                event.preventDefault();
                alert("Please enter a valid payment amount.");
                return;
            }

            if (amount > balance) {
                event.preventDefault();
                alert("Payment amount cannot exceed the outstanding balance.");
            }

        });


    // Sidebar toggle
    function toggleSidebar() {
        document.getElementById("appSidebar").classList.toggle("show");
    }
</script>

</body>
</html>
