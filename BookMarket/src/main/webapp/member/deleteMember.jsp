<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="../dbconn.jsp" %>
<%
	String sessionId = (String) session.getAttribute("sessionId");

	if (sessionId != null) {
		PreparedStatement pstmt = null;

		try {
			String sql = "DELETE FROM member WHERE id = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, sessionId);
			pstmt.executeUpdate();
			
			session.invalidate();
		} catch(SQLException ex) {
			out.println("SQLException: " + ex.getMessage());
		} finally {
			if (pstmt != null)
				pstmt.close();
			if (conn != null)
				conn.close();
		}
	}
	response.sendRedirect("../welcome.jsp");
%>
