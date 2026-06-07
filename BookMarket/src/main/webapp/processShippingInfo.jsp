<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.net.URLEncoder" %>
<%
	request.setCharacterEncoding("UTF-8");

	Cookie cartIdCookie = new Cookie("Shipping_cartId",
		URLEncoder.encode(request.getParameter("cartId") != null ? request.getParameter("cartId") : "", "utf-8"));
	Cookie nameCookie = new Cookie("Shipping_name",
		URLEncoder.encode(request.getParameter("name") != null ? request.getParameter("name") : "", "utf-8"));
	Cookie shippingDateCookie = new Cookie("Shipping_shippingDate",
		URLEncoder.encode(request.getParameter("shippingDate") != null ? request.getParameter("shippingDate") : "", "utf-8"));
	Cookie countryCookie = new Cookie("Shipping_country",
		URLEncoder.encode(request.getParameter("country") != null ? request.getParameter("country") : "", "utf-8"));
	Cookie zipCodeCookie = new Cookie("Shipping_zipCode",
		URLEncoder.encode(request.getParameter("zipCode") != null ? request.getParameter("zipCode") : "", "utf-8"));
	Cookie addressNameCookie = new Cookie("Shipping_addressName",
		URLEncoder.encode(request.getParameter("addressName") != null ? request.getParameter("addressName") : "", "utf-8"));

	int maxAge = 24 * 60 * 60;
	cartIdCookie.setMaxAge(maxAge);
	nameCookie.setMaxAge(maxAge);
	shippingDateCookie.setMaxAge(maxAge);
	countryCookie.setMaxAge(maxAge);
	zipCodeCookie.setMaxAge(maxAge);
	addressNameCookie.setMaxAge(maxAge);

	response.addCookie(cartIdCookie);
	response.addCookie(nameCookie);
	response.addCookie(shippingDateCookie);
	response.addCookie(countryCookie);
	response.addCookie(zipCodeCookie);
	response.addCookie(addressNameCookie);

	response.sendRedirect("orderConfirmation.jsp");
%>
