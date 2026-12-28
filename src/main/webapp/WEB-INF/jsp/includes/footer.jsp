<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<footer class="app-footer">

	<p>
		&copy; 2026 MY DENTAL. All rights reserved. <br> Dental Clinic
		Management System
	</p>

</footer>

<%-- The message has been shown above, so remove it --%>
<c:remove var="successMessage" scope="session" />
<c:remove var="errorMessage" scope="session" />