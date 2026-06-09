<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*" %>
<%@ page errorPage = "exceptionNoBookId.jsp" %>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
<title>도서 정보</title>
<script type="text/javascript">
	function addToCart() {
		if (confirm("도서를 장바구니에 추가하시겠습니까?")) {
			document.addForm.submit();
		} else {
			document.addForm.reset();
		}
	}
	
	function deleteConfirm(id) {
		if (confirm("해당 도서를 삭제합니다!!") == true)
			location.href = "./deleteBook.jsp?id=" + id;
		else
			return;
	}
</script>
</head>
<body>
	<fmt:bundle basename="bundle.message">
	<div class="container py-4">
		<%@ include file="menu.jsp" %>
		
		<div class="p-5 mb-4 bg-body-tertiary rounded-3">
			<div class="container-fluid py-5">
				<h1 class="display-5 fw-bold">도서 정보</h1>
				<p class="col-md-8 fs-4">BookInfo</p>
			</div>
		</div>
		
		<%@ include file="dbconn.jsp" %>
		<%
			String id = request.getParameter("id");
			PreparedStatement pstmt = null;
			ResultSet rs = null;
			String sql = "SELECT * FROM book WHERE b_id=?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, id);
			rs = pstmt.executeQuery();
			if (rs.next()) {
		%>
		
		<div class="row align-items-md-stretch">
			<div class="col-md-5">
				<img src="./resources/images/<%= rs.getString("b_fileName") %>" style="width: 70%" />
			</div>
			<div class="col-md-6">
				<h3><b><%= rs.getString("b_name") %></b></h3>
				<p><%= rs.getString("b_description") %></p>
				<p><b><fmt:message key="bookId" /> : </b><span class="badge text-bg-danger"><%= rs.getString("b_id") %></span></p>
				<p><b><fmt:message key="author" /></b> : <%= rs.getString("b_author") %></p>
				<p><b><fmt:message key="publisher" /></b> : <%= rs.getString("b_publisher") %></p>
				<p><b><fmt:message key="releaseDate" /></b> : <%= rs.getString("b_releaseDate") %></p>
				<p><b><fmt:message key="category" /></b> : <%= rs.getString("b_category") %></p>
				<p><b><fmt:message key="unitsInStock" /></b> : <%= rs.getString("b_unitsInStock") %></p>
				<h4><fmt:message key="unitPrice" /> : <%= rs.getString("b_unitPrice") %></h4>
				<p>
					<form name="addForm" action="./addCart.jsp?id=<%= rs.getString("b_id") %>" method="post">
						<a href="#" class="btn btn-info" onclick="addToCart()">장바구니 담기</a>
						<a href="./cart.jsp" class="btn btn-warning">장바구니 &raquo;</a>
						<a href="./books.jsp" class="btn btn-secondary">도서 목록 &raquo;</a>
						<%
							if (request.isUserInRole("admin")) {
						%>
						<a href="./updateBook.jsp?id=<%= rs.getString("b_id") %>" class="btn btn-success">수정 &raquo;</a>
						<a href="#" onclick="deleteConfirm('<%= rs.getString("b_id") %>')" class="btn btn-danger">삭제 &raquo;</a>
						<%
							}
						%>
					</form>
				</p>
			</div>
		</div>
		<%
			}
			if (rs != null) rs.close();
			if (pstmt != null) pstmt.close();
			if (conn != null) conn.close();
		%>
		
		<jsp:include page="footer.jsp" />
	</div>
	</fmt:bundle>
</body>
</html>
