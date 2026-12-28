
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Error | MY DENTAL</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">

<style>
body {
	background: var(--md-bg);
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 20px;
}

.error-card {
	background: white;
	padding: 45px 35px;
	border-radius: 15px;
	text-align: center;
	max-width: 480px;
	width: 100%;
	box-shadow: 0 5px 25px rgba(0, 0, 0, 0.06);
}

.error-icon {
	font-size: 65px;
	color: var(--md-primary);
	margin-bottom: 15px;
}

.error-code {
	font-size: 55px;
	font-weight: 700;
	color: var(--md-primary);
	margin-bottom: 10px;
}

.error-card h3 {
	color: var(--md-ink);
	font-weight: 600;
}

.error-card p {
	color: var(--md-muted);
	margin: 15px 0 25px;
}
</style>
</head>

<body>

	<div class="error-card">

		<div class="error-icon">
			<i class="bi bi-exclamation-circle"></i>
		</div>

		<div class="error-code">
			<%=request.getAttribute("jakarta.servlet.error.status_code") != null
		? request.getAttribute("jakarta.servlet.error.status_code")
		: "Error"%>
		</div>

		<h3>Oops! Something Went Wrong</h3>

		<p>We are sorry, but the requested page could not be displayed.
			Please try again or return to the login page.</p>

		<a href="${pageContext.request.contextPath}/login"
			class="btn btn-primary"> <i class="bi bi-house-door"></i> Back to
			Login
		</a>

	</div>

</body>
</html>
