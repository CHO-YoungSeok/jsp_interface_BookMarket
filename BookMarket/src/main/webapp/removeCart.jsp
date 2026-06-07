<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="dto.Book" %>
<%
	String id = request.getParameter("id");
	if (id == null || id.trim().equals("")) {
		response.sendRedirect("cart.jsp");
		return;
	}

	ArrayList<Book> cartList = (ArrayList<Book>) session.getAttribute("cartlist");
	if (cartList != null) {
		for (int i = cartList.size() - 1; i >= 0; i--) {
			if (cartList.get(i).getBookId().equals(id)) {
				cartList.remove(i);
				break;
			}
		}
	}

	response.sendRedirect("cart.jsp");
%>
