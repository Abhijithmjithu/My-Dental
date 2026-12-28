<%
if (!"DOCTOR".equals(session.getAttribute("role"))) {
	response.sendRedirect(request.getContextPath() + "/login");
	return;
}
response.setHeader("Cache-Control", "no-store");
%>