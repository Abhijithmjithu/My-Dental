<%
String currentPage = (String) request.getAttribute("jakarta.servlet.forward.request_uri");
if (currentPage == null) currentPage = request.getRequestURI();
%>

<aside class="app-sidebar" id="appSidebar">

    <div class="sidebar-label">MAIN MENU</div>

    <a href="${pageContext.request.contextPath}/admin/dashboard"
       class="nav-link <%=currentPage.endsWith("/dashboard") ? "active" : ""%>">
        <i class="bi bi-grid-1x2"></i>Dashboard
    </a>

    <div class="sidebar-label">MANAGEMENT</div>

    <a href="${pageContext.request.contextPath}/admin/doctors"
       class="nav-link <%=currentPage.endsWith("/doctors") ? "active" : ""%>">
        <i class="bi bi-person-badge"></i>Doctors
    </a>

    <a href="${pageContext.request.contextPath}/admin/patients"
       class="nav-link <%=currentPage.endsWith("/patients") ? "active" : ""%>">
        <i class="bi bi-people"></i>Patients
    </a>

    <a href="${pageContext.request.contextPath}/admin/appointments"
       class="nav-link <%=currentPage.endsWith("/appointments") ? "active" : ""%>">
        <i class="bi bi-calendar-check"></i>Appointments
    </a>

    <div class="sidebar-label">CLINIC</div>

    <a href="${pageContext.request.contextPath}/admin/consultations"
       class="nav-link <%=currentPage.endsWith("/consultations") ? "active" : ""%>">
        <i class="bi bi-clipboard2-pulse"></i>Consultations
    </a>

    <a href="${pageContext.request.contextPath}/admin/prescriptions"
       class="nav-link <%=currentPage.endsWith("/prescriptions") ? "active" : ""%>">
        <i class="bi bi-prescription2"></i>Prescriptions
    </a>

    <div class="sidebar-label">FINANCE</div>

    <a href="${pageContext.request.contextPath}/admin/bills"
       class="nav-link <%=currentPage.endsWith("/bills") ? "active" : ""%>">
        <i class="bi bi-receipt"></i>Bills
    </a>

    <a href="${pageContext.request.contextPath}/admin/payments"
       class="nav-link <%=currentPage.endsWith("/payments") ? "active" : ""%>">
        <i class="bi bi-credit-card"></i>Payments
    </a>

</aside>