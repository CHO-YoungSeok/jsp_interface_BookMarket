<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
<title>회원 목록 관리</title>
<style>
	.admin-badge {
		background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
		color: white;
		padding: 3px 10px;
		border-radius: 20px;
		font-size: 0.75rem;
		font-weight: bold;
	}
	.table-hover tbody tr:hover {
		background-color: #f0f4ff;
	}
	.action-btn {
		font-size: 0.8rem;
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
			String adminUser = request.getRemoteUser();
		%>

		<div class="p-5 mb-4 bg-body-tertiary rounded-3">
			<div class="container-fluid py-5">
				<h1 class="display-5 fw-bold">
					회원 목록 관리
					<span class="admin-badge ms-2">ADMIN</span>
				</h1>
				<p class="col-md-8 fs-4">Member List Management</p>
			</div>
		</div>

		<div class="row">
			<div class="col-12">
				<%@ include file="../dbconn.jsp" %>
				<%
					PreparedStatement pstmt = null;
					ResultSet rs = null;
					int totalCount = 0;
					try {
						String sql = "SELECT * FROM member ORDER BY id";
						pstmt = conn.prepareStatement(sql, ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
						rs = pstmt.executeQuery();

						// 총 인원 수 계산
						if (rs.last()) {
							totalCount = rs.getRow();
							rs.beforeFirst();
						}
				%>
				<div class="d-flex justify-content-between align-items-center mb-3">
					<h5 class="mb-0">전체 회원 수: <span class="badge bg-primary"><%= totalCount %></span>명</h5>
				</div>
				<div class="table-responsive">
					<table class="table table-bordered table-hover align-middle">
						<thead class="table-dark">
							<tr>
								<th>아이디</th>
								<th>성명</th>
								<th>성별</th>
								<th>생일</th>
								<th>이메일</th>
								<th>전화번호</th>
								<th>가입일</th>
								<th>관리</th>
							</tr>
						</thead>
						<tbody>
							<%
								while (rs.next()) {
									String memberId = rs.getString("id");
							%>
							<tr>
								<td><strong><%= memberId %></strong></td>
								<td><%= rs.getString("name") %></td>
								<td><%= rs.getString("gender") %></td>
								<td><%= rs.getString("birth") %></td>
								<td><%= rs.getString("mail") %></td>
								<td><%= rs.getString("phone") %></td>
								<td><%= rs.getString("regist_day") != null ? rs.getString("regist_day") : "-" %></td>
								<td>
									<a href="memberDetail.jsp?id=<%= memberId %>" class="btn btn-sm btn-outline-primary action-btn">조회</a>
									<a href="adminUpdateMember.jsp?id=<%= memberId %>" class="btn btn-sm btn-outline-warning action-btn">수정</a>
									<a href="adminDeleteMember.jsp?id=<%= memberId %>" class="btn btn-sm btn-outline-danger action-btn"
										onclick="return confirm('<%= memberId %> 회원을 삭제하시겠습니까?')">삭제</a>
								</td>
							</tr>
							<%
								}
							} catch(SQLException ex) {
								out.println("<div class='alert alert-danger'>SQLException: " + ex.getMessage() + "</div>");
							} finally {
								if (rs != null) rs.close();
								if (pstmt != null) pstmt.close();
								if (conn != null) conn.close();
							}
							%>
						</tbody>
					</table>
				</div>
			</div>
		</div>

		<%@ include file="../footer.jsp" %>
	</div>
</body>
</html>
