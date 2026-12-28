<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<nav class="app-navbar">

	<div class="d-flex align-items-center gap-3">

		<button class="sidebar-toggle" type="button" onclick="toggleSidebar()">
			<i class="bi bi-list"></i>
		</button>

		<a href="${pageContext.request.contextPath}/doctor/dashboard" class="app-brand">
			<i class="bi bi-heart-pulse-fill"></i> MY DENTAL
		</a>

	</div>

	<div class="navbar-right">

		<div class="user-chip">

			<div class="user-avatar">D</div>

			<div>
				<div class="fw-semibold">
					<c:out value="${sessionScope.displayName}" default="Doctor" />
				</div>
				<span class="role-badge">DOCTOR</span>
			</div>

		</div>

		<a href="${pageContext.request.contextPath}/logout"
			class="btn btn-danger btn-sm"> <i class="bi bi-box-arrow-right"></i>
			Logout
		</a>

	</div>

</nav>