<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
<title>회원 정보 수정 (관리자)</title>
<style>
	.admin-badge {
		background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
		color: white;
		padding: 3px 10px;
		border-radius: 20px;
		font-size: 0.75rem;
		font-weight: bold;
	}
</style>
</head>
<body>
	<div class="container py-4">
		<%@ include file="../menu.jsp" %>

		<%
			if (!request.isUserInRole("admin")) {
				response.sendRedirect("../login.jsp");
				return;
			}
		%>

		<div class="p-5 mb-4 bg-body-tertiary rounded-3">
			<div class="container-fluid py-5">
				<h1 class="display-5 fw-bold">
					회원 정보 수정
					<span class="admin-badge ms-2">ADMIN</span>
				</h1>
				<p class="col-md-8 fs-4">Member Information Update</p>
			</div>
		</div>

		<div class="row align-items-md-stretch">
			<div class="col-md-8 mx-auto">
				<%@ include file="../dbconn.jsp" %>
				<%
					String memberId = request.getParameter("id");
					PreparedStatement pstmt = null;
					ResultSet rs = null;

					try {
						String sql = "SELECT * FROM member WHERE id = ?";
						pstmt = conn.prepareStatement(sql);
						pstmt.setString(1, memberId);
						rs = pstmt.executeQuery();

						if (rs.next()) {
				%>
				<form name="adminUpdateMember" action="processAdminUpdateMember.jsp" method="post">
					<input type="hidden" name="id" value="<%= rs.getString("id") %>">
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">아이디</label>
						<div class="col-sm-9">
							<input type="text" name="id_display" class="form-control" value="<%= rs.getString("id") %>" readonly>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">비밀번호</label>
						<div class="col-sm-9">
							<input type="password" name="password" id="m_password" class="form-control" value="<%= rs.getString("password") %>">
							<div class="invalid-feedback"></div>
							<small class="text-muted">규칙: 필수 입력 / 최대 10자</small>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">성명</label>
						<div class="col-sm-9">
							<input type="text" name="name" id="m_name" class="form-control" value="<%= rs.getString("name") %>">
							<div class="invalid-feedback"></div>
							<small class="text-muted">규칙: 필수 입력 / 최대 10자</small>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">성별</label>
						<div class="col-sm-9 pt-2">
							<div class="form-check form-check-inline">
								<input class="form-check-input" type="radio" name="gender" value="남"
									<%= rs.getString("gender").equals("남") ? "checked" : "" %>>
								<label class="form-check-label">남</label>
							</div>
							<div class="form-check form-check-inline">
								<input class="form-check-input" type="radio" name="gender" value="여"
									<%= rs.getString("gender").equals("여") ? "checked" : "" %>>
								<label class="form-check-label">여</label>
							</div>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">생일</label>
						<div class="col-sm-9">
							<input type="text" name="birth" id="m_birth" class="form-control" value="<%= rs.getString("birth") %>" placeholder="YYYY-MM-DD">
							<div class="invalid-feedback"></div>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">이메일</label>
						<div class="col-sm-9">
							<input type="email" name="mail" id="m_mail" class="form-control" value="<%= rs.getString("mail") %>">
							<div class="invalid-feedback"></div>
							<small class="text-muted">규칙: 선택 입력 / 이메일 형식 / 최대 30자</small>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">전화번호</label>
						<div class="col-sm-9">
							<input type="text" name="phone" id="m_phone" class="form-control" value="<%= rs.getString("phone") %>">
							<div class="invalid-feedback"></div>
							<small class="text-muted">규칙: 선택 입력 / 숫자·-·+ 허용 / 최대 20자</small>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">주소</label>
						<div class="col-sm-9">
							<input type="text" name="address" id="m_address" class="form-control" value="<%= rs.getString("address") %>">
							<div class="invalid-feedback"></div>
							<small class="text-muted">규칙: 선택 입력 / 최대 90자</small>
						</div>
					</div>
					<div class="mb-3 row">
						<div class="col-sm-offset-3 col-sm-9">
							<input type="submit" class="btn btn-primary" value="수정">
							<a href="memberList.jsp" class="btn btn-secondary">취소</a>
						</div>
					</div>
				</form>
				<%
						} else {
							out.println("<div class='alert alert-warning'>해당 회원 정보를 찾을 수 없습니다.</div>");
						}
					} catch(SQLException ex) {
						out.println("<div class='alert alert-danger'>SQLException: " + ex.getMessage() + "</div>");
					} finally {
						if (rs != null) rs.close();
						if (pstmt != null) pstmt.close();
						if (conn != null) conn.close();
					}
				%>
			</div>
		</div>

		<%@ include file="../footer.jsp" %>
	</div>
	<script src="../resources/js/validation.js?v=<%= System.currentTimeMillis() %>"></script>
</body>
</html>
