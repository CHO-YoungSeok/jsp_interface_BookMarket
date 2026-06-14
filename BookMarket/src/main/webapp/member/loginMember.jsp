<%@ page contentType="text/html; charset=utf-8" %>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
<title>회원 로그인</title>
</head>
<body>
	<div class="container py-4">
		<%@ include file="../menu.jsp" %>

		<div class="p-5 mb-4 bg-body-tertiary rounded-3">
			<div class="container-fluid py-5">
				<h1 class="display-5 fw-bold">회원 로그인</h1>
				<p class="col-md-8 fs-4">Membership Login</p>
			</div>
		</div>

		<div class="row align-items-md-stretch text-center">
			<div class="row justify-content-center align-items-center">
				<div class="col-md-6">
					<h3>Please sign in</h3>
					<%
						String error = request.getParameter("error");
						if (error != null) {
							out.println("<div class='alert alert-danger'>");
							out.println("아이디와 비밀번호를 확인해 주세요");
							out.println("</div>");
						}
					%>
					<form class="form-signin" action="processLoginMember.jsp" method="post">
						<div class="form-floating mb-3">
							<input type="text" class="form-control" name="id" required autofocus>
							<label for="floatingInput">ID</label>
						</div>
						<div class="form-floating mb-3">
							<input type="password" class="form-control" name="password" required>
							<label for="floatingInput">Password</label>
						</div>
						<button class="btn btn-lg btn-success w-100" type="submit">로그인</button>
					</form>
					<a href="<c:url value='/member/addMember.jsp' />" class="btn btn-lg w-100">회원 가입</a>
				</div>				
			</div>
		</div>

		<%@ include file="../footer.jsp" %>
	</div>
</body>
</html>
