<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<%
	request.setCharacterEncoding("UTF-8"); // ← 반드시 include 및 getParameter() 호출 전에 위치해야 함
%>
<%@ include file="../dbconn.jsp" %>
<%

	// 관리자 권한 확인 (Tomcat 컨테이너 인증)
	if (!request.isUserInRole("admin")) {
		response.sendRedirect("../login.jsp");
		return;
	}

	String id = request.getParameter("id");
	String password = request.getParameter("password");
	String name = request.getParameter("name");
	String gender = request.getParameter("gender");
	String birth = request.getParameter("birth");
	String mail = request.getParameter("mail");
	String phone = request.getParameter("phone");
	String address = request.getParameter("address");

	PreparedStatement pstmt = null;

	try {
		String sql = "UPDATE member SET password=?, name=?, gender=?, birth=?, mail=?, phone=?, address=? WHERE id=?";
		pstmt = conn.prepareStatement(sql);
		pstmt.setString(1, password);
		pstmt.setString(2, name);
		pstmt.setString(3, gender);
		pstmt.setString(4, birth);
		pstmt.setString(5, mail);
		pstmt.setString(6, phone);
		pstmt.setString(7, address);
		pstmt.setString(8, id);
		pstmt.executeUpdate();
	} catch(SQLException ex) {
		// sendRedirect 전에 out.println을 쓰면 충돌 발생 → 세션에 에러 저장 후 리다이렉트
		session.setAttribute("updateError", ex.getMessage());
	} finally {
		if (pstmt != null)
			pstmt.close();
		if (conn != null)
			conn.close();
	}

	response.sendRedirect("memberList.jsp");
%>
