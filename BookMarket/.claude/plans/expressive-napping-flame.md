# Ch14 북마켓 주문 처리 페이지 구현 계획

## Context

Ch14 목표: 쿠키(Cookie)를 이용하여 배송 정보를 저장하고, 장바구니 → 배송 정보 입력 → 주문 확인 → 주문 완료/취소까지 이어지는 주문 처리 흐름을 완성한다.

전체 흐름:
```
cart.jsp → shippingInfo.jsp → processShippingInfo.jsp → orderConfirmation.jsp → thankCustomer.jsp
                                                                                └→ checkOutCancelled.jsp
```

---

## 현재 상태 분석

관련 파일 6개 모두 `src/main/webapp/` 에 존재하나 git 미추적 상태(`??`).  
PDF 스펙과 비교 결과:

| 파일 | 상태 | 비고 |
|------|------|------|
| `cart.jsp` | ✅ 완료 | "주문하기" 버튼 → shippingInfo.jsp?cartId=... 이미 연결됨 |
| `shippingInfo.jsp` | ✅ 완료 | 폼 필드, 버튼, action 모두 PDF 일치 |
| `processShippingInfo.jsp` | ✅ 완료 | 쿠키 6개 생성·저장 후 orderConfirmation.jsp 리다이렉트 |
| `orderConfirmation.jsp` | ⚠️ 수정 필요 | 제목·레이아웃이 PDF 불일치 |
| `thankCustomer.jsp` | ⚠️ 경미한 수정 | 부제목 텍스트 PDF 불일치 |
| `checkOutCancelled.jsp` | ✅ 완료 | PDF 일치 |

---

## 수정 사항

### 1. `src/main/webapp/orderConfirmation.jsp` (주요 수정)

**PDF 기준 (p.31~34):**
- 페이지 제목: `주문 정보` / `Order Info`
- 영수증 컨테이너: `<div class="row align-items-md-stretch alert alert-info">` 안에 `<h1>영수증</h1>` 헤더
- 좌측 컬럼(col-4): 배송 주소 — 성명, 우편번호, 주소(국가)
- 우측 컬럼(col-4): 배송일 날짜
- 테이블 컬럼: 도서 / 수 / 가격 / 소계 (PDF p.33 기준)
- 버튼: 이전(shippingInfo.jsp?cartId=...) / 주문 인증(thankCustomer.jsp) / 취소(checkOutCancelled.jsp)

**현재 코드 문제:**
- 제목이 "주문 확인" / "Order Confirmation" → "주문 정보" / "Order Info" 로 변경 필요
- `alert alert-info` + 영수증 헤더 구조 없음 → 추가 필요
- 배송 주소 레이아웃 format이 PDF와 다름 (성명/우편번호/주소 순서)

### 2. `src/main/webapp/thankCustomer.jsp` (경미한 수정)

**PDF 기준 (p.35~36):**
- 부제목: `Order Completed`

**현재 코드:** `Thank You!` → `Order Completed` 로 변경

---

## 구현 계획 (순서)

### Step 1: orderConfirmation.jsp 수정
- `<title>주문 정보</title>` 및 `<h1>주문 정보</h1>` / `<p>Order Info</p>` 로 변경
- 영수증 섹션을 `<div class="row align-items-md-stretch alert alert-info">` 로 감싸고 `<h1>영수증</h1>` 추가
- 좌측: 성명, 우편번호, 주소(국가) 표시
- 우측: 배송일 표시
- 테이블 헤더 순서: 도서 / 수 / 가격 / 소계

### Step 2: thankCustomer.jsp 수정
- 부제목 `Thank You!` → `Order Completed` 변경

---

## 핵심 파일 경로

| 파일 | 역할 |
|------|------|
| `src/main/webapp/cart.jsp` | 장바구니 (수정 불필요) |
| `src/main/webapp/shippingInfo.jsp` | 배송 정보 입력 폼 (수정 불필요) |
| `src/main/webapp/processShippingInfo.jsp` | 쿠키 저장 처리 (수정 불필요) |
| `src/main/webapp/orderConfirmation.jsp` | **주문 정보 확인 (수정 필요)** |
| `src/main/webapp/thankCustomer.jsp` | 주문 완료 + 세션/쿠키 정리 (경미한 수정) |
| `src/main/webapp/checkOutCancelled.jsp` | 주문 취소 (수정 불필요) |

---

## 검증 방법

1. 서버 실행 후 books.jsp → 도서 선택 → 장바구니 추가
2. cart.jsp에서 "주문하기" 클릭 → shippingInfo.jsp 이동 확인
3. 배송 정보 입력 후 "등록" → processShippingInfo.jsp가 쿠키 6개 저장 → orderConfirmation.jsp 이동
4. orderConfirmation.jsp에서 "주문 정보" 제목, "영수증" 섹션, 배송 주소, 도서 목록, 총액 표시 확인
5. "주문 인증" 클릭 → thankCustomer.jsp: 감사 메시지, 배송일, 주문번호 표시 확인
6. 브라우저 개발자도구에서 Shipping_* 쿠키 삭제 확인, 세션 무효화 확인
7. "취소" 클릭 → checkOutCancelled.jsp: "주문이 취소되었습니다." 확인
