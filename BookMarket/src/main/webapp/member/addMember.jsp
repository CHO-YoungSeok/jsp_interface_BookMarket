<%@ page contentType="text/html; charset=utf-8" %>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" />
<title>회원 가입</title>
</head>
<body>
	<div class="container py-4">
		<%@ include file="../menu.jsp" %>

		<div class="p-5 mb-4 bg-body-tertiary rounded-3">
			<div class="container-fluid py-5">
				<h1 class="display-5 fw-bold">회원 가입</h1>
				<p class="col-md-8 fs-4">Membership Joining</p>
			</div>
		</div>

		<div class="row align-items-md-stretch">
			<div class="col-md-8 mx-auto">
				<form name="newMember" action="processAddMember.jsp" method="post">
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">아이디</label>
						<div class="col-sm-9">
							<input type="text" name="id" class="form-control" placeholder="id">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">비밀번호</label>
						<div class="col-sm-9">
							<input type="password" name="password" class="form-control" placeholder="password">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">성명</label>
						<div class="col-sm-9">
							<input type="text" name="name" class="form-control" placeholder="name">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">성별</label>
						<div class="col-sm-9 pt-2">
							<div class="form-check form-check-inline">
								<input class="form-check-input" type="radio" name="gender" value="남" checked>
								<label class="form-check-label">남</label>
							</div>
							<div class="form-check form-check-inline">
								<input class="form-check-input" type="radio" name="gender" value="여">
								<label class="form-check-label">여</label>
							</div>
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">생일</label>
						<div class="col-sm-9">
							<input type="text" name="birth" class="form-control" placeholder="yyyy/mm/dd">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">이메일</label>
						<div class="col-sm-9">
							<input type="email" name="mail" class="form-control" placeholder="mail@example.com">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">전화번호</label>
						<div class="col-sm-9">
							<input type="text" name="phone" class="form-control" placeholder="010-0000-0000">
						</div>
					</div>
					<div class="mb-3 row">
						<label class="col-sm-3 col-form-label">주소</label>
						<div class="col-sm-9">
							<input type="text" name="address" class="form-control" placeholder="address">
						</div>
					</div>
					<div class="mb-3 row">
						<div class="col-sm-offset-3 col-sm-9">
							<button type="submit" class="btn btn-primary">등록</button>
							<button type="reset" class="btn btn-secondary">취소</button>
						</div>
					</div>
				</form>
			</div>
		</div>

		<%@ include file="../footer.jsp" %>
	</div>
</body>
</html>
