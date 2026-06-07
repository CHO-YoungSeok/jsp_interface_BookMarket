// ── 공통 유틸리티 ──────────────────────────────────────────────────────────────

/**
 * 폼 내 모든 유효성 오류 표시를 초기화한다
 */
function clearErrors(form) {
	var invalidInputs = form.querySelectorAll('.is-invalid');
	invalidInputs.forEach(function(el) {
		el.classList.remove('is-invalid');
	});
	var errorMsgs = form.querySelectorAll('.validation-error');
	errorMsgs.forEach(function(el) {
		el.remove();
	});
}

/**
 * 특정 필드 바로 아래에 오류 메시지를 표시한다
 * @param {HTMLElement} inputEl - 오류가 발생한 입력 요소
 * @param {string}      rule    - 위반한 규칙 설명 (예: "최대 10자")
 * @param {string}      message - 사용자에게 표시할 오류 메시지
 */
function showError(inputEl, rule, message) {
	inputEl.classList.add('is-invalid');
	// 이미 오류 메시지가 있으면 중복 추가 방지
	var next = inputEl.nextElementSibling;
	if (next && next.classList.contains('validation-error')) {
		return;
	}
	var div = document.createElement('div');
	div.className = 'validation-error invalid-feedback';
	div.style.display = 'block';
	div.innerHTML = '<strong>[규칙: ' + rule + ']</strong> ' + message;
	inputEl.parentNode.insertBefore(div, inputEl.nextSibling);
}

// ── 도서 등록/수정 유효성 검사 ──────────────────────────────────────────────────

function CheckAddBook() {
	var form = document.newBook;

	var bookId      = document.getElementById("bookId");
	var name        = document.getElementById("name");
	var unitPrice   = document.getElementById("unitPrice");
	var unitsInStock = document.getElementById("unitsInStock");
	var description = document.getElementById("description");

	clearErrors(form);

	var hasError = false;

	// 도서 코드 체크
	var bookIdRegex = /^ISBN[0-9]{4,11}$/;
	if (!bookIdRegex.test(bookId.value)) {
		showError(bookId,
			"ISBN + 숫자 조합 5~12자, ISBN으로 시작",
			"도서 코드는 'ISBN'으로 시작하고 숫자를 포함하여 5~12자로 입력하세요. (예: ISBN1234)");
		hasError = true;
	}

	// 도서명 체크
	if (name.value.length < 4 || name.value.length > 50) {
		showError(name,
			"최소 4자 ~ 최대 50자",
			"도서명은 4자 이상 50자 이하로 입력하세요.");
		hasError = true;
	}

	// 가격 체크
	if (unitPrice.value.length === 0 || isNaN(unitPrice.value)) {
		showError(unitPrice,
			"숫자만 입력",
			"가격은 숫자만 입력하세요.");
		hasError = true;
	} else if (Number(unitPrice.value) < 0) {
		showError(unitPrice,
			"0 이상의 숫자",
			"가격에 음수를 입력할 수 없습니다.");
		hasError = true;
	}

	// 재고 수 체크
	if (isNaN(unitsInStock.value)) {
		showError(unitsInStock,
			"숫자만 입력",
			"재고 수는 숫자만 입력하세요.");
		hasError = true;
	}

	// 상세설명 체크
	if (description.value.length < 100) {
		showError(description,
			"최소 100자 이상",
			"상세설명은 100자 이상 입력하세요. (현재: " + description.value.length + "자)");
		hasError = true;
	}

	if (hasError) return false;

	form.submit();
}

// ── 회원 정보 수정 유효성 검사 ──────────────────────────────────────────────────
/**
 * DB 스키마(member.sql) 기준 제약:
 *   password  VARCHAR(10)  NOT NULL
 *   name      VARCHAR(10)  NOT NULL
 *   birth     VARCHAR(10)
 *   mail      VARCHAR(30)
 *   phone     VARCHAR(20)
 *   address   VARCHAR(90)
 *
 * @param {string} formName - document[formName] 으로 접근할 폼의 name 속성값
 */
function checkMember(formName) {
	var form = document[formName];

	var password = form.password;
	var name     = form.name;
	var birth    = form.birth;
	var mail     = form.mail;
	var phone    = form.phone;
	var address  = form.address;

	clearErrors(form);

	var hasError = false;

	// ── 비밀번호 ──────────────────────────────────────────────
	if (password.value.trim().length === 0) {
		showError(password,
			"필수 입력",
			"비밀번호를 입력하세요.");
		hasError = true;
	} else if (password.value.length > 10) {
		showError(password,
			"최대 10자",
			"비밀번호는 최대 10자까지만 입력 가능합니다. (현재: " + password.value.length + "자)");
		hasError = true;
	}

	// ── 성명 ─────────────────────────────────────────────────
	if (name.value.trim().length === 0) {
		showError(name,
			"필수 입력",
			"이름을 입력하세요.");
		hasError = true;
	} else if (name.value.length > 10) {
		showError(name,
			"최대 10자",
			"이름은 최대 10자까지만 입력 가능합니다. (현재: " + name.value.length + "자)");
		hasError = true;
	}

	// ── 생일 (선택) ──────────────────────────────────────────
	if (birth && birth.value.length > 0) {
		if (birth.value.length > 10) {
			showError(birth,
				"최대 10자",
				"생일은 최대 10자까지 입력 가능합니다.");
			hasError = true;
		} else if (!/^\d{4}-\d{2}-\d{2}$/.test(birth.value)) {
			showError(birth,
				"YYYY-MM-DD 형식",
				"생일 형식이 올바르지 않습니다. 예) 1990-01-01");
			hasError = true;
		}
	}

	// ── 이메일 (선택) ────────────────────────────────────────
	if (mail && mail.value.length > 0) {
		if (mail.value.length > 30) {
			showError(mail,
				"최대 30자",
				"이메일은 최대 30자까지만 입력 가능합니다. (현재: " + mail.value.length + "자)");
			hasError = true;
		} else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(mail.value)) {
			showError(mail,
				"이메일 형식 (xxx@xxx.xx)",
				"이메일 형식이 올바르지 않습니다. 예) example@email.com");
			hasError = true;
		}
	}

	// ── 전화번호 (선택) ──────────────────────────────────────
	if (phone && phone.value.length > 0) {
		if (phone.value.length > 20) {
			showError(phone,
				"최대 20자",
				"전화번호는 최대 20자까지만 입력 가능합니다.");
			hasError = true;
		} else if (!/^[0-9\-+\s()]+$/.test(phone.value)) {
			showError(phone,
				"숫자, -, + 만 허용",
				"전화번호는 숫자와 -, + 기호만 입력 가능합니다. 예) 010-1234-5678");
			hasError = true;
		}
	}

	// ── 주소 (선택) ──────────────────────────────────────────
	if (address && address.value.length > 90) {
		showError(address,
			"최대 90자",
			"주소는 최대 90자까지만 입력 가능합니다. (현재: " + address.value.length + "자)");
		hasError = true;
	}

	if (hasError) return false;

	// 모든 검사 통과 → 폼 전송
	form.submit();
}
