<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
<title>회원 상세 정보</title>
<style>
	.admin-badge {
		background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
		color: white;
		padding: 3px 10px;
		border-radius: 20px;
		font-size: 0.75rem;
		font-weight: bold;
	}
	.info-card {
		background: #f8f9fa;
		border-left: 4px solid #764ba2;
		padding: 1rem;
		margin-bottom: 0.5rem;
		border-radius: 0 8px 8px 0;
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
					회원 상세 정보
					<span class="admin-badge ms-2">ADMIN</span>
				</h1>
				<p class="col-md-8 fs-4">Member Detail Information</p>
			</div>
		</div>

		<div class="row">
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
				<table class="table table-bordered">
					<tbody>
						<tr>
							<th class="table-secondary" style="width:30%">아이디</th>
							<td><strong><%= rs.getString("id") %></strong></td>
						</tr>
						<tr>
							<th class="table-secondary">성명</th>
							<td><%= rs.getString("name") %></td>
						</tr>
						<tr>
							<th class="table-secondary">성별</th>
							<td><%= rs.getString("gender") %></td>
						</tr>
						<tr>
							<th class="table-secondary">생일</th>
							<td><%= rs.getString("birth") %></td>
						</tr>
						<tr>
							<th class="table-secondary">이메일</th>
							<td><%= rs.getString("mail") %></td>
						</tr>
						<tr>
							<th class="table-secondary">전화번호</th>
							<td><%= rs.getString("phone") %></td>
						</tr>
						<tr>
							<th class="table-secondary">주소</th>
							<td><%= rs.getString("address") %></td>
						</tr>
						<tr>
							<th class="table-secondary">가입일</th>
							<td><%= rs.getString("regist_day") != null ? rs.getString("regist_day") : "-" %></td>
						</tr>
					</tbody>
				</table>
				<div class="mt-3">
					<a href="adminUpdateMember.jsp?id=<%= memberId %>" class="btn btn-warning">수정</a>
					<a href="adminDeleteMember.jsp?id=<%= memberId %>" class="btn btn-danger"
						onclick="return confirm('<%= memberId %> 회원을 삭제하시겠습니까?')">삭제</a>
					<a href="memberList.jsp" class="btn btn-secondary">목록으로</a>
				</div>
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
</body>
</html>
