<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
	String language = request.getParameter("language");
	if (language != null) {
		session.setAttribute("language", language);
	}
	String currentLanguage = (String) session.getAttribute("language");
%>
<fmt:setLocale value="<%= currentLanguage %>" />

<header class="pb-3 mb-4 border-bottom">
	<div class="container d-flex flex-wrap justify-content-center">
		<a href="./welcome.jsp"
			class="d-flex align-items-center mb-3 mb-md-0 me-md-auto text-dark text-decoration-none">
			<svg width="32" height="32" fill="currentColor" class="bi bi-house-fill" viewBox="0 0 16 16">
				<path
					d="M8.707 1.5a1 1 0 0 0-1.414 0L.646 8.146a.5.5 0 0 0 .708.708L8 2.207l6.646 6.647a.5.5 0 0 0 .708-.708L13 5.793V2.5a.5.5 0 0 0-.5-.5h-1a.5.5 0 0 0-.5.5v1.293L8.707 1.5z" />
				<path d="m8 3.293 6 6V13.5a1.5 1.5 0 0 1-1.5 1.5h-9A1.5 1.5 0 0 1 2 13.5V9.293l6-6z" />
			</svg>
			<span class="fs-4 ms-2">BookMarket</span>
		</a>

		<ul class="nav nav-pills">
			<li class="nav-item"><a href="./welcome.jsp" class="nav-link text-dark">Home</a></li>
			<li class="nav-item"><a href="./books.jsp" class="nav-link text-dark">Book List</a></li>
			<li class="nav-item"><a href="./addBook.jsp" class="nav-link text-dark">Add Book</a></li>
		</ul>
	</div>
</header>