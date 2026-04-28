<%@ page contentType="text/html; charset=utf-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="dto.Book" %>
<%@ page import="dao.BookRepository" %>
<%@ page errorPage = "exceptionNoBookId.jsp" %>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
<title>도서 정보</title>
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
		
		<%
			String id = request.getParameter("id");
			BookRepository bookDAO = BookRepository.getInstance();
			Book book = bookDAO.getBookById(id);
		%>
		
		<div class="row align-items-md-stretch">
			<div class="col-md-5">
				<img src="./resources/images/<%= book.getFilename() %>" style="width: 70%" />
			</div>
			<div class="col-md-6">
				<h3><b><%= book.getName() %></b></h3>
				<p><%= book.getDescription() %></p>
				<p><b><fmt:message key="bookId" /> : </b><span class="badge text-bg-danger"><%= book.getBookId() %></span></p>
				<p><b><fmt:message key="author" /></b> : <%= book.getAuthor() %></p>
				<p><b><fmt:message key="publisher" /></b> : <%= book.getPublisher() %></p>
				<p><b><fmt:message key="releaseDate" /></b> : <%= book.getReleaseDate() %></p>
				<p><b><fmt:message key="category" /></b> : <%= book.getCategory() %></p>
				<p><b><fmt:message key="unitsInStock" /></b> : <%= book.getUnitsInStock() %></p>
				<h4><fmt:message key="unitPrice" /> : <%= book.getUnitPrice() %></h4>
				<p>
					<a href="#" class="btn btn-info">도서주문 &raquo;</a>
					<a href="./books.jsp" class="btn btn-secondary">도서 목록 &raquo;</a>
					<a href="./deleteBook.jsp?id=<%= book.getBookId() %>" class="btn btn-danger" onclick="return confirm('정말 삭제하시겠습니까?');">삭제 &raquo;</a>
					<a href="./modifyBook.jsp?id=<%= book.getBookId() %>" class="btn btn-danger" onclick="return confirm('정말 수정하시겠습니까?');">수정 &raquo;</a>
				</p>
			</div>
		</div>
		
		<jsp:include page="footer.jsp" />
	</div>
	</fmt:bundle>
</body>
</html>
