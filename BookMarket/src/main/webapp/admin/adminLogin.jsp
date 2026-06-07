<%@ page contentType="text/html; charset=utf-8" %>
<%
	// 로그인 성공 직후 이 페이지로 오게 되며, 곧바로 메인 페이지(Home)로 리다이렉트 합니다.
	response.sendRedirect("../welcome.jsp");
%>
