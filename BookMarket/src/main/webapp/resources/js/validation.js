function CheckAddBook() {

	var bookId = document.getElementById("bookId");
	var name = document.getElementById("name");
	var unitPrice = document.getElementById("unitPrice");
	var unitsInStock = document.getElementById("unitsInStock");
	var description = document.getElementById("description");

	// 도서아이디 체크
	if (!check(/^ISBN[0-9]{4,11}$/, bookId, "[도서 코드]\nISBN과 숫자를 조합하여 5~12자까지 입력하세요\n첫 글자는 반드시 ISBN로 시작하세요"))
		return false;

	// 도서명 체크
	if (name.value.length < 4 || name.value.length > 50) {
		alert("[도서명]\n최소 4자에서 최대 50자까지 입력하세요");
		name.focus();
		return false;
	}

	// 도서 가격 체크
	if (unitPrice.value.length == 0 || isNaN(unitPrice.value)) {
		alert("[가격]\n숫자만 입력하세요");
		unitPrice.focus();
		return false;
	}

	if (unitPrice.value < 0) {
		alert("[가격]\n음수를 입력할 수 없습니다");
		unitPrice.focus();
		return false;
	}

	// 재고 수 체크
	if (isNaN(unitsInStock.value)) {
		alert("[재고 수]\n숫자만 입력하세요");
		unitsInStock.focus();
		return false;
	}

	if (description.value.length < 100) {
		alert("[상세설명]\n최소 100자 이상 입력하세요");
		description.focus();
		return false;
	}

	function check(regExp, e, msg) {
		if (regExp.test(e.value)) {
			return true;
		}
		alert(msg);
		e.focus();
		return false;
	}

	document.newBook.submit()
}

/* ────────────────────────────────────────────────────────────
 * 회원 정보 수정 유효성 검사 (updateMember.jsp / adminUpdateMember.jsp 공용)
 *
 * DB 스키마(member.sql) 기준 제약:
 *   password  VARCHAR(10) NOT NULL
 *   name      VARCHAR(10) NOT NULL
 *   birth     VARCHAR(10)
 *   mail      VARCHAR(30)
 *   phone     VARCHAR(20)
 *   address   VARCHAR(90)
 *
 * 위반 시: alert() 대신 해당 필드 아래에 인라인 에러 메시지를 표시합니다.
 * ──────────────────────────────────────────────────────────── */

/**
 * 특정 필드를 invalid 상태로 표시하고 에러 메시지를 인라인으로 출력한다.
 * @param {HTMLElement} inputEl  - 입력 요소
 * @param {string}      message  - 표시할 에러 메시지
 */
function _showMemberError(inputEl, message) {
	inputEl.classList.add("is-invalid");

	// 이미 추가된 feedback 요소가 있으면 재사용, 없으면 생성
	var feedback = inputEl.parentElement.querySelector(".invalid-feedback");
	if (!feedback) {
		feedback = document.createElement("div");
		feedback.className = "invalid-feedback";
		inputEl.parentElement.appendChild(feedback);
	}
	feedback.textContent = message;
	inputEl.focus();
}

/**
 * 폼 내의 모든 invalid 상태를 초기화한다.
 * @param {HTMLFormElement} form
 */
function _clearMemberErrors(form) {
	var invalids = form.querySelectorAll(".is-invalid");
	invalids.forEach(function (el) {
		el.classList.remove("is-invalid");
	});
	var feedbacks = form.querySelectorAll(".invalid-feedback");
	feedbacks.forEach(function (el) {
		el.textContent = "";
	});
}

/**
 * 회원 수정 폼 - 유효성 검사 없이 바로 폼 제출
 * @param {string} formName - document[formName] 으로 접근할 form의 name 속성값
 */
function checkMember(formName) {
	var form = document[formName];
	form.submit();
}
