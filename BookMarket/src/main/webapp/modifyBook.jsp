<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="dao.BookRepository" %>
<%@ page import="dto.Book" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
<script type="text/javascript" src="./resources/js/validation.js"></script>
<title>도서 수정</title>
</head>

<body>
	<fmt:bundle basename="bundle.message">
	<div class="container py-4">
		<%@ include file="menu.jsp" %>
		
	<%
		String id = request.getParameter("id");
		BookRepository dao = BookRepository.getInstance();
	 	Book oldBook = dao.getBookById(id);
 	%>
		
		<div class="p-5 mb-4 bg-body-tertiary rounded-3">
			<div class="container-fluid py-5">
				<h1 class="display-5 fw-bold"><fmt:message key="title" /></h1>
				<p class="col-md-8 fs-4">Book Addition</p>
			</div>
		</div>
		
		
		<div class="row align-items-md-stretch">
			<div class="text-end">
				<a href="logout.jsp" class="btn btn-sm btn-success pull-right">logout</a>
			</div>
			<form name="newBook" action="./modify_process.jsp" method="post" enctype="multipart/form-data">
				<input type="hidden" name="oldBookId" value=<%= oldBook.getBookId() %>>
				
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="bookId" /></label>
					<div class="col-sm-3">
						<input type="text" id="bookId" name="bookId" class="form-control" value="<%= oldBook.getBookId() %>">
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="name" /></label>
					<div class="col-sm-3">
						<input type="text" id="name" name="name" class="form-control" value="<%= oldBook.getName() %>">
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="unitPrice" /></label>
					<div class="col-sm-3">
						<input type="text" id="unitPrice" name="unitPrice" class="form-control" value="<%= oldBook.getUnitPrice() %>">
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="author" /></label>
					<div class="col-sm-3">
						<input type="text" name="author" class="form-control" value="<%= oldBook.getAuthor() %>">
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="publisher" /></label>
					<div class="col-sm-3">
						<input type="text" name="publisher" class="form-control" value="<%= oldBook.getPublisher() %>">
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="releaseDate" /></label>
					<div class="col-sm-3">
						<input type="text" name="releaseDate" class="form-control" value="<%= oldBook.getReleaseDate() %>">
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="description" /></label>
					<div class="col-sm-5">
						<textarea id="description" name="description" cols="50" rows="2" class="form-control"><%= oldBook.getDescription() %></textarea>
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="category" /></label>
					<div class="col-sm-3">
						<input type="text" name="category" class="form-control" value="<%= oldBook.getCategory() %>">
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="unitsInStock" /></label>
					<div class="col-sm-3">
						<input type="text" id="unitsInStock" name="unitsInStock" class="form-control" value="<%= oldBook.getUnitsInStock() %>">
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="condition" /></label>
					<div class="col-sm-5">
						<input type="radio" name="condition" value="New" checked><fmt:message key="condition_New" />
						<input type="radio" name="condition" value="Old"><fmt:message key="condition_Old" />
						<input type="radio" name="condition" value="EBook"><fmt:message key="condition_Ebook" />
					</div>
				</div>
				<div class="mb-3 row">
					<label class="col-sm-2"><fmt:message key="bookImage" /></label>
					<div class="col-sm-5">
						<input type="file" name="bookImage" class="form-control">
					</div>
				</div>
				
				<div class="mb-3 row">
					<div class="col-sm-offset-2 col-sm-10">
						<input type="button" class="btn btn-primary" value='<fmt:message key="button" />' onclick="CheckAddBook()">
					</div>
				</div>
			</form>
		</div>
		
		<jsp:include page="footer.jsp" />
	</div>
	</fmt:bundle>
</body>
</html>
