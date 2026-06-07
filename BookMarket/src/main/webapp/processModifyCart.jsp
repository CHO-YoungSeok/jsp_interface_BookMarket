<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="dto.Book" %>
<%
	request.setCharacterEncoding("UTF-8");

	String id = request.getParameter("id");
	String quantityStr = request.getParameter("quantity");

	if (id == null || id.trim().equals("") || quantityStr == null) {
		response.sendRedirect("cart.jsp");
		return;
	}

	int quantity = 1;
	try {
		quantity = Integer.parseInt(quantityStr);
	} catch (NumberFormatException e) {
		response.sendRedirect("cart.jsp");
		return;
	}

	if (quantity < 1) quantity = 1;

	ArrayList<Book> cartList = (ArrayList<Book>) session.getAttribute("cartlist");
	if (cartList != null) {
		for (Book b : cartList) {
			if (b.getBookId().equals(id)) {
				b.setQuantity(quantity);
				break;
			}
		}
	}

	response.sendRedirect("cart.jsp");
%>
