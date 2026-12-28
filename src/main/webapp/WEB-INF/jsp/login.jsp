<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login | MY DENTAL</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<!-- Global CSS -->
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">

<!-- Login CSS -->
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/login.css">
</head>

<body>

	<div class="auth-wrap">

		<!-- LEFT SIDE -->
		<div class="auth-hero">

			<div class="brand-icon">
				<i class="bi bi-tooth"></i>
			</div>

			<h1>MY DENTAL</h1>

			<h4 class="mb-3">Your Clinic, Simplified.</h4>

			<p>Welcome to MY DENTAL, a smart and simple way to manage your
				dental clinic operations.</p>

			<ul>
				<li><i class="bi bi-check-circle-fill"></i> Manage patients and
					medical records</li>

				<li><i class="bi bi-check-circle-fill"></i> Schedule and manage
					appointments</li>

				<li><i class="bi bi-check-circle-fill"></i> Maintain
					consultations and prescriptions</li>

				<li><i class="bi bi-check-circle-fill"></i> Manage billing and
					payments</li>
			</ul>

			<div class="auth-hero-footer">
				<i class="bi bi-heart-pulse"></i> Better care. Better management.
			</div>

		</div>


		<!-- RIGHT SIDE -->
		<div class="auth-form-side">

			<div class="auth-card">

				<div class="login-heading">
					<div class="login-icon">
						<i class="bi bi-person-lock"></i>
					</div>

					<h2>Welcome Back!</h2>

					<p>Sign in to access your account</p>
				</div>


				<!-- Error message -->
				<%
				if (request.getAttribute("error") != null) {
				%>
				<div class="alert alert-danger">
					<i class="bi bi-exclamation-circle me-2"></i>
					<%=request.getAttribute("error")%>
				</div>
				<%
				}
				%>


				<form action="${pageContext.request.contextPath}/login"
					method="post">

					<div class="mb-3">
						<label class="form-label" for="username"> Username </label>

						<div class="input-group login-input">
							<span class="input-group-text"> <i class="bi bi-person"></i>
							</span> <input type="text" class="form-control" id="username"
								name="username" placeholder="Enter your username" required>
						</div>
					</div>


					<div class="mb-3">
						<label class="form-label" for="password"> Password </label>

						<div class="input-group login-input">
							<span class="input-group-text"> <i class="bi bi-lock"></i>
							</span> <input type="password" class="form-control" id="password"
								name="password" placeholder="Enter your password" required>

						</div>
					</div>



					<button type="submit" class="btn btn-primary w-100 login-button">

						Sign In <i class="bi bi-arrow-right ms-2"></i>

					</button>

				</form>


				<div class="login-footer">
					<p>MY DENTAL &copy; 2026</p>
					<span>Dental Clinic Management System</span>
				</div>

			</div>

		</div>

	</div>


</body>
</html>
