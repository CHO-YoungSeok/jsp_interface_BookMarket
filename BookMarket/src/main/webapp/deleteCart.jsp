<%@ page contentType="text/html; charset=utf-8" %>
<%
	String cartId = request.getParameter("cartId");
	if (cartId == null || cartId.trim().equals("")) {
		response.sendRedirect("cart.jsp");
		return;
	}

	session.invalidate();
	response.sendRedirect("cart.jsp");
%>
