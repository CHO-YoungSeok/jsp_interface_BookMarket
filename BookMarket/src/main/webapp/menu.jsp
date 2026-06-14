<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/html; charset=utf-8" %>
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
			<li class="nav-item"><a href="<c:url value='/welcome.jsp' />" class="nav-link text-dark">Home</a></li>
			<li class="nav-item"><a href="<c:url value='/books.jsp' />" class="nav-link text-dark">도서 목록</a></li>
			<li class="nav-item"><a href="<c:url value='/cart.jsp' />" class="nav-link text-dark">Cart</a></li>
			<li class="nav-item"><a href="<c:url value='/addBook.jsp' />" class="nav-link">도서 등록</a></li>
			<li class="nav-item"><a href="<c:url value='/editBook.jsp?edit=update' />" class="nav-link">도서 수정</a></li>
			<li class="nav-item"><a href="<c:url value='/editBook.jsp?edit=delete' />" class="nav-link">도서 삭제</a></li>
			<li class="nav-item"><a href="<c:url value='/admin/memberList.jsp' />" class="nav-link">회원 관리</a></li>
			<li class="nav-item"><a href="<c:url value='/BoardListAction.do' />" class="nav-link">게시판</a></li>
			<%
			// 1순위: admin 권한 검사
			if (request.isUserInRole("admin")) {
		%>
				<li class="nav-item"><a href="<c:url value='/logout.jsp' />" class="nav-link text-dark">로그아웃</a></li>
				<li style="padding-top: 7px; color: #764ba2"><strong>[관리자: <%= request.getRemoteUser() %>]</strong></li>
		<%
			// 2순위: 일반 회원 세션 검사
			} else if (session.getAttribute("sessionId") != null) {
		%>
				<li class="nav-item"><a href="<c:url value='/member/logoutMember.jsp' />" class="nav-link text-dark">로그아웃</a></li>
				<li class="nav-item"><a href="<c:url value='/member/updateMember.jsp' />" class="nav-link text-dark">회원 수정</a></li>
				<li style="padding-top: 7px; color: black">[${sessionId} 님]</li>
		<%
			// 3순위: 미로그인 (게스트)
			} else {
		%>
				<li class="nav-item"><a href="<c:url value='/member/loginMember.jsp' />" class="nav-link text-dark">회원 로그인</a></li>
				<li class="nav-item"><a href="<c:url value='/admin/adminLogin.jsp' />" class="nav-link text-dark">관리자 로그인</a></li>
		<%
			}
		%>
		
			
			
			
		</ul>
	</div>
</header>