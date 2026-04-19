<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="dao.BookRepository" %>
<%
	String id = request.getParameter("id");
	if (id != null && !id.trim().isEmpty()) {
		BookRepository dao = BookRepository.getInstance();
		dao.deleteBook(id);
	}
	response.sendRedirect("books.jsp");
%>
