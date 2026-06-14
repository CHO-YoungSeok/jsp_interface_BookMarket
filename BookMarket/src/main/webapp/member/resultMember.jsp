<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
<title>회원 가입 완료</title>
</head>
<body>
	<div class="container py-4">
		<%@ include file="../menu.jsp" %>

		<div class="p-5 mb-4 bg-body-tertiary rounded-3">
			<div class="container-fluid py-5">
				<h1 class="display-5 fw-bold">회원 가입 완료</h1>
				<p class="col-md-8 fs-4">Welcome to BookMarket</p>
			</div>
		</div>

		<div class="row align-items-md-stretch text-center">
			<h2 class="alert alert-success">회원 가입을 축하합니다!</h2>
			<p>
				<a href="<c:url value='/member/loginMember.jsp' />" class="btn btn-success">로그인</a>
				<a href="<c:url value='/welcome.jsp' />" class="btn btn-secondary">홈으로</a>
			</p>
		</div>

		<%@ include file="../footer.jsp" %>
	</div>
</body>
</html>
