<%
String currentPage = (String) request.getAttribute("jakarta.servlet.forward.request_uri");
if (currentPage == null) currentPage = request.getRequestURI();
%>

<aside class="app-sidebar" id="appSidebar">

    <div class="sidebar-label">DOCTOR MENU</div>

    <a href="${pageContext.request.contextPath}/doctor/dashboard"
       class="nav-link <%=currentPage.endsWith("/dashboard") ? "active" : ""%>">
        <i class="bi bi-grid-1x2"></i>Dashboard
    </a>

    <div class="sidebar-label">MY WORK</div>

    <a href="${pageContext.request.contextPath}/doctor/appointments"
       class="nav-link <%=currentPage.endsWith("/appointments") ? "active" : ""%>">
        <i class="bi bi-calendar-check"></i>My Appointments
    </a>

    <a href="${pageContext.request.contextPath}/doctor/consultations"
       class="nav-link <%=currentPage.endsWith("/consultations") ? "active" : ""%>">
        <i class="bi bi-clipboard2-pulse"></i>Consultations
    </a>

    <a href="${pageContext.request.contextPath}/doctor/prescriptions"
       class="nav-link <%=currentPage.endsWith("/prescriptions") ? "active" : ""%>">
        <i class="bi bi-prescription2"></i>Prescriptions
    </a>

</aside>