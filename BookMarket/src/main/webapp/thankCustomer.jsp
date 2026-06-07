<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.net.URLDecoder" %>
<%
	request.setCharacterEncoding("UTF-8");

	String shipping_cartId = "";
	String shipping_shippingDate = "";

	Cookie[] cookies = request.getCookies();
	if (cookies != null) {
		for (int i = 0; i < cookies.length; i++) {
			Cookie c = cookies[i];
			String n = c.getName();
			if (n.equals("Shipping_cartId"))
				shipping_cartId = URLDecoder.decode(c.getValue(), "utf-8");
			if (n.equals("Shipping_shippingDate"))
				shipping_shippingDate = URLDecoder.decode(c.getValue(), "utf-8");
		}
	}
%>
<html>
<head>
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
	<title>주문 완료</title>
</head>
<body>
<div class="container py-4">
	<%@ include file="menu.jsp" %>

	<div class="p-5 mb-4 bg-body-tertiary rounded-3">
		<div class="container-fluid py-5">
			<h1 class="display-5 fw-bold">주문 완료</h1>
			<p class="col-md-8 fs-4">Order Completed</p>
		</div>
	</div>

	<div class="row align-items-md-stretch">
		<div class="col-md-12">
			<h2 class="alert alert-success">주문해 주셔서 감사합니다!</h2>
			<p>주문확인 정보는 입력하신 메일로 발송됩니다.</p>
			<p>배송예정일: <strong><%= shipping_shippingDate %></strong> 에 배송될 예정입니다!</p>
			<p>주문번호 : <strong><%= shipping_cartId %></strong></p>
		</div>
	</div>

	<div class="mt-3">
		<a href="./books.jsp" class="btn btn-secondary">&laquo; 도서 목록</a>
	</div>

	<jsp:include page="footer.jsp" />
</div>
</body>
</html>
<%
	session.invalidate();

	if (cookies != null) {
		String[] cookieNames = {"Shipping_cartId", "Shipping_name", "Shipping_shippingDate",
		                        "Shipping_country", "Shipping_zipCode", "Shipping_addressName"};
		for (int i = 0; i < cookies.length; i++) {
			Cookie c = cookies[i];
			for (String cookieName : cookieNames) {
				if (c.getName().equals(cookieName)) {
					c.setMaxAge(0);
					response.addCookie(c);
				}
			}
		}
	}
%>
