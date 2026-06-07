<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.sql.*" %>
<%@ page import="dto.Book" %>
<%@ include file="dbconn.jsp" %>
<%
	String id = request.getParameter("id");
	if (id == null || id.trim().equals("")) {
		response.sendRedirect("books.jsp");
		return;
	}

	PreparedStatement pstmt = null;
	ResultSet rs = null;
	String sql = "SELECT * FROM book WHERE b_id=?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, id);
	rs = pstmt.executeQuery();

	Book book = null;
	if (rs.next()) {
		book = new Book();
		book.setBookId(rs.getString("b_id"));
		book.setName(rs.getString("b_name"));
		book.setUnitPrice(rs.getInt("b_unitPrice"));
		book.setAuthor(rs.getString("b_author"));
		book.setDescription(rs.getString("b_description"));
		book.setPublisher(rs.getString("b_publisher"));
		book.setCategory(rs.getString("b_category"));
		book.setUnitsInStock(rs.getLong("b_unitsInStock"));
		book.setReleaseDate(rs.getString("b_releaseDate"));
		book.setCondition(rs.getString("b_condition"));
		book.setFilename(rs.getString("b_fileName"));
	} else {
		response.sendRedirect("exceptionNoBookId.jsp");
		return;
	}

	ArrayList<Book> list = (ArrayList<Book>) session.getAttribute("cartlist");
	if (list == null) {
		list = new ArrayList<Book>();
		session.setAttribute("cartlist", list);
	}

	boolean found = false;
	for (int i = 0; i < list.size(); i++) {
		Book item = list.get(i);
		if (item.getBookId().equals(id)) {
			item.setQuantity(item.getQuantity() + 1);
			found = true;
			break;
		}
	}

	if (!found) {
		book.setQuantity(1);
		list.add(book);
	}

	if (rs != null) rs.close();
	if (pstmt != null) pstmt.close();
	if (conn != null) conn.close();

	response.sendRedirect("book.jsp?id=" + id);
%>
