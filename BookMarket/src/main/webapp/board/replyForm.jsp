<%@ page contentType="text/html; charset=utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
	String name = (String) request.getAttribute("name");
	mvc.model.BoardDTO board = (mvc.model.BoardDTO) request.getAttribute("board");
	String parentSubject = board.getSubject();
	if (!parentSubject.startsWith("Re: ")) {
		parentSubject = "Re: " + parentSubject;
	}
%>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
<title>Board - Reply</title>
</head>
<script type="text/javascript">
	function checkForm() {
		if (!document.newWrite.id.value) {
			alert("아이디를 입력하세요.");
			return false;
		}
		if (!document.newWrite.passwd.value) {
			alert("비밀번호를 입력하세요.");
			return false;
		}
		if (!document.newWrite.subject.value) {
			alert("제목을 입력하세요.");
			return false;
		}
		if (!document.newWrite.content.value) {
			alert("내용을 입력하세요.");
			return false;
		}		
	}
</script>
<body>
<div class="container py-4">
	<jsp:include page="../menu.jsp" />
	
	 <div class="p-5 mb-4 bg-body-tertiary rounded-3">
      <div class="container-fluid py-5">
        <h1 class="display-5 fw-bold">게시판 댓글 달기</h1>
        <p class="col-md-8 fs-4">Board Reply</p>      
      </div>
    </div>

	<div class="row align-items-md-stretch   text-center">	 	

		<form name="newWrite" action="./BoardReplyAction.do?pageNum=<%=request.getAttribute("page")%>"  method="post" onsubmit="return checkForm()">
			<input name="ref" type="hidden" value="<%=board.getRef()%>">
			<input name="step" type="hidden" value="<%=board.getStep()%>">
			<input name="depth" type="hidden" value="<%=board.getDepth()%>">
			
			<div class="mb-3 row">
				<label class="col-sm-2 control-label" >아이디</label>
				<div class="col-sm-3">
					<input name="id" type="text" class="form-control" value="${sessionId}" placeholder="id" readonly>
				</div>
			</div>
			<div class="mb-3 row">
				<label class="col-sm-2 control-label" >비밀번호</label>
				<div class="col-sm-3">
					<input name="passwd" type="password" class="form-control" placeholder="password">
				</div>
			</div>
			<div class="mb-3 row">
				<label class="col-sm-2 control-label" >제목</label>
				<div class="col-sm-5">
					<input name="subject" type="text" class="form-control" value="<%=parentSubject%>" placeholder="subject">
				</div>
			</div>
		<div class="mb-3 row">
				<label class="col-sm-2 control-label" >내용</label>
				<div class="col-sm-8">
					<textarea name="content" cols="50" rows="5" class="form-control" placeholder="content"></textarea>
				</div>
			</div>
			<div class="mb-3 row">
				<div class="col-sm-offset-2 col-sm-10 ">
				 <input type="submit" class="btn btn-primary " value="등록 ">				
				<input type="button" class="btn btn-secondary " value="취소 " onclick="history.back()">
				</div>
			</div>
		</form>
		
	</div>
	<jsp:include page="../footer.jsp" />
	</div>
</body>
</html>
