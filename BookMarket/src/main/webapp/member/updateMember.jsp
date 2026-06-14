<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
<script src="../resources/js/validation.js"></script>
<title>회원 수정</title>
</head>
<body>
	<div class="container py-4">
		<%@ include file="../menu.jsp" %>
		<%@ include file="../dbconn.jsp" %>

		<div class="p-5 mb-4 bg-body-tertiary rounded-3">
			<div class="container-fluid py-5">
				<h1 class="display-5 fw-bold">회원 수정</h1>
				<p class="col-md-8 fs-4">Membership Updating</p>
			</div>
		</div>

		<div class="row align-items-md-stretch">
			<div class="col-md-8 mx-auto">
				<%
					String sessionId = (String) session.getAttribute("sessionId");
					if (sessionId == null) {
						response.sendRedirect("loginMember.jsp");
					}

					PreparedStatement pstmt = null;
					ResultSet rs = null;

					try {
						String sql = "SELECT * FROM member WHERE id = ?";
						pstmt = conn.prepareStatement(sql);
						pstmt.setString(1, sessionId);
						rs = pstmt.executeQuery();

						if (rs.next()) {
				%>
				<form name="updateMember" action="processUpdateMember.jsp" method="post">
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">아이디</label>
						<div class="col-sm-9">
							<input type="text" name="id" class="form-control" value="<%=rs.getString("id")%>" readonly>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">비밀번호</label>
						<div class="col-sm-9">
							<input type="password" name="password" class="form-control" value="<%=rs.getString("password")%>">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">성명</label>
						<div class="col-sm-9">
							<input type="text" name="name" class="form-control" value="<%=rs.getString("name")%>">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">성별</label>
						<div class="col-sm-9 pt-2">
							<div class="form-check form-check-inline">
								<input class="form-check-input" type="radio" name="gender" value="남" 
									<%=rs.getString("gender").equals("남") ? "checked" : ""%>>
								<label class="form-check-label">남</label>
							</div>
							<div class="form-check form-check-inline">
								<input class="form-check-input" type="radio" name="gender" value="여" 
									<%=rs.getString("gender").equals("여") ? "checked" : ""%>>
								<label class="form-check-label">여</label>
							</div>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">생일</label>
						<div class="col-sm-9">
							<input type="text" name="birth" class="form-control" value="<%=rs.getString("birth")%>">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">이메일</label>
						<div class="col-sm-9">
							<input type="email" name="mail" class="form-control" value="<%=rs.getString("mail")%>">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">전화번호</label>
						<div class="col-sm-9">
							<input type="text" name="phone" class="form-control" value="<%=rs.getString("phone")%>">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">주소</label>
						<div class="col-sm-9">
							<input type="text" name="address" class="form-control" value="<%=rs.getString("address")%>">
						</div>
					</div>
					<div class="mb-3 row">
						<div class="col-sm-offset-3 col-sm-9">
							<input type="button" class="btn btn-primary" value="수정" onclick="checkMember('updateMember')">
							<a href="deleteMember.jsp" class="btn btn-danger">탈퇴</a>
							<button type="reset" class="btn btn-secondary">취소</button>
						</div>
					</div>
				</form>
				<%
						}
					} catch(SQLException ex) {
						out.println("SQLException: " + ex.getMessage());
					} finally {
						if (rs != null)
							rs.close();
						if (pstmt != null)
							pstmt.close();
						if (conn != null)
							conn.close();
					}
				%>
			</div>
		</div>

		<%@ include file="../footer.jsp" %>
	</div>
</body>
</html>
