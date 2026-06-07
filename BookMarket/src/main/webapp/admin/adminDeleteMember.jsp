<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="../dbconn.jsp" %>
<%
	// 관리자 권한 확인 (Tomcat 컨테이너 인증)
	if (!request.isUserInRole("admin")) {
		response.sendRedirect("../login.jsp");
		return;
	}

	String memberId = request.getParameter("id");

	if (memberId != null && !memberId.isEmpty()) {
		PreparedStatement pstmt = null;

		try {
			String sql = "DELETE FROM member WHERE id = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, memberId);
			pstmt.executeUpdate();
		} catch(SQLException ex) {
			out.println("SQLException: " + ex.getMessage());
		} finally {
			if (pstmt != null)
				pstmt.close();
			if (conn != null)
				conn.close();
		}
	}

	response.sendRedirect("memberList.jsp");
%>
