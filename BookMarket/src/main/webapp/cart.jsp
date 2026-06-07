<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="dto.Book" %>
<%
	String cartId = session.getId();
%>
<html>
<head>
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
	<title>장바구니</title>
</head>
<body>
<div class="container py-4">
	<%@ include file="menu.jsp" %>

	<div class="p-5 mb-4 bg-body-tertiary rounded-3">
		<div class="container-fluid py-5">
			<h1 class="display-5 fw-bold">장바구니</h1>
			<p class="col-md-8 fs-4">Cart</p>
		</div>
	</div>

	<div class="row align-items-md-stretch">
		<div class="row">
			<table width="100%">
				<tr>
					<td align="left">
						<a href="./deleteCart.jsp?cartId=<%= cartId %>" class="btn btn-danger"
						   onclick="return confirm('장바구니를 모두 비우시겠습니까?');">전체 삭제</a>
					</td>
					<td align="right">
						<a href="./shippingInfo.jsp?cartId=<%= cartId %>" class="btn btn-success">주문하기</a>
					</td>
				</tr>
			</table>

			<div style="padding-top: 30px">
				<table class="table table-hover">
					<tr>
						<th>도서</th>
						<th>가격</th>
						<th>수량</th>
						<th>소계</th>
						<th>비고</th>
					</tr>
					<%
						int sum = 0;
						ArrayList<Book> cartList = (ArrayList<Book>) session.getAttribute("cartlist");
						if (cartList == null) {
							cartList = new ArrayList<Book>();
						}
						for (int i = 0; i < cartList.size(); i++) {
							Book book = cartList.get(i);
							int total = book.getUnitPrice() * book.getQuantity();
							sum = sum + total;
					%>
					<tr data-price="<%= book.getUnitPrice() %>">
						<td><%= book.getBookId() %> - <%= book.getName() %></td>
						<td><%= book.getUnitPrice() %></td>
						<td>
							<form action="./processModifyCart.jsp" method="post"
							      class="d-flex align-items-center gap-1">
								<input type="hidden" name="id" value="<%= book.getBookId() %>">
								<input type="number" name="quantity" value="<%= book.getQuantity() %>"
								       min="1" class="form-control form-control-sm qty-input" style="width:65px">
								<button type="submit" class="btn btn-sm btn-warning ms-1">수정하기</button>
							</form>
						</td>
						<td class="subtotal"><%= total %></td>
						<td>
							<a href="./removeCart.jsp?id=<%= book.getBookId() %>"
							   class="badge text-bg-danger"
							   onclick="return confirm('삭제하시겠습니까?');">삭제하기</a>
						</td>
					</tr>
					<%
						}
					%>
					<tr>
						<th></th>
						<th></th>
						<th>총액</th>
						<th><%= sum %></th>
						<th></th>
					</tr>
				</table>

				<a href="./books.jsp" class="btn btn-secondary">&laquo; 쇼핑 계속하기</a>
			</div>
		</div>
	</div>

	<jsp:include page="footer.jsp" />
</div>
<script>

document.querySelectorAll('.qty-input').forEach(function(input) {
	input.addEventListener('change', function() {
		if (parseInt(this.value) < 1) this.value = 1;
		updateSubtotal(this.closest('tr'));
	});
});
function updateSubtotal(row) {
	var price = parseInt(row.dataset.price);
	var qty = parseInt(row.querySelector('.qty-input').value);
	row.querySelector('.subtotal').textContent = (price * qty).toLocaleString();
}
</script>
</body>
</html>
