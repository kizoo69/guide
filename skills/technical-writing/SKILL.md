---
name: technical-writing
description: >
  Guidelines and standards for Korean technical writing and documentation,
  building on the writing skill. Covers English terminology usage over phonetic
  transliteration, avoiding obscure Hanja translations and OOP jargon,
  expanding abbreviations, and concrete, evidence-based, context-rich technical
  style with code formatting. Use whenever authoring, translating, or reviewing
  technical documents, posts, comments, or explanations in Korean.
---

# 한국어 기술 글쓰기 지침

이 문서는 `writing` 스킬(`../writing/SKILL.md`)의 한국어 글쓰기 기본 원칙 위에 소프트웨어와 프로그래밍 전문 용어와 기술 문서 작성 규칙을 얹은 하위 지침이다.

## 용어 기준

### 1. 음차 대신 원어를 쓴다

한국어 음차는 이해를 돕지 못한다. 원어를 그대로 쓴다.

- [씀] CSS, JavaScript, API, cache, class, annotation
- [안 씀] 클래스, 애노테이션

초중등 교육과정의 기초 학술 용어(수학, 과학)는 이미 굳은 한국어 표현을 쓴다. 공교육으로 개념이 자리 잡은 말은 한국어 쪽이 이해에 유리하다.

- [씀] 벡터(vector), 행렬(matrix), 내적(inner product), 차원(dimension), 분포(distribution), 함수(function), 변수(variable), 정수(integer), 실수(real number), 회전(rotation), 격자(grid), 오차(error)

이런 용어는 처음 쓸 때 원어를 괄호 속에 병기할 수 있다.

### 2. 뜻을 가리는 한자 번역어 대신 원어를 쓴다

- 재귀(호출) -> recursion, 객체 -> object, 개체 -> entity, 객체 지향 -> object-oriented, 상속 -> inheritance, 명령줄 -> command line, 기민 -> agile, 예외 -> exception, 부동소수점 -> floating point

### 3. 이미 한국어인 용어

- 비개발자도 일상에서 쓰는 외래어(web -> 웹, file -> 파일, browser -> 브라우저, code -> 코드, coding -> 코딩, program -> 프로그램, programming -> 프로그래밍)는 이미 한국어의 일부다. 그 밖의 프로그래밍과 컴퓨터 과학 용어(test, type, module 등)는 원어로 쓴다.
- 뜻이 정확히 옮겨진 우리말 번역어는 그대로 쓴다. 예: font -> 글꼴("웹 폰트"가 아니라 "웹 글꼴", "font file"이 아니라 "글꼴 파일").

### 4. 군더더기 "사용자 정의"를 뺀다

"정의"만으로 뜻이 통한다. "사용자"는 군더더기다.

- [씀] 함수 정의, type 정의, custom exception
- [안 씀] 사용자 정의 함수, 사용자 정의 타입, 사용자 정의 exception

### 5. 모호한 OOP 용어 대신 엄밀한 학술 용어를 쓴다

OOP, 객체지향, 상속(inheritance) 같은 용어는 수학에서 정확히 규정하기 어려운 개념을 성의 없이 뭉뚱그린 것이다. 글과 말을 모호하게 만드는 흔한 사례이므로 피한다.

[안 씀]

- OOP, 객체지향, 객체지향 프로그래밍
- 상속(inheritance): 무엇을 상속하는지 불분명
- 다형성(polymorphism): 뜻이 너무 넓다
- 캡슐화: 모호한 번역어
- "OOP 몇 대 원칙" 같이 학술 근거 없는 주장

[씀]

- Abstract Data Type (ADT): 연산으로 정의되는 data type
- Type definition: type을 정의하는 것
- Encapsulation: client와 implementation을 information hiding으로 나누는 것
- Modularization: 코드를 독립된 module로 나누는 것
- Subtyping: type 사이의 대체 가능성 관계. Java의 `implements`가 가깝다
- Subclassing: class 사이의 구현 공유 관계. Java의 `extends`가 가깝다

언어 기능을 설명할 때는 그 언어의 keyword를 그대로 쓴다. "상속한다" 대신 "`extends`한다", "`implements`한다"로 쓴다.

- Java: `class`, `interface`, `extends`, `implements`, `abstract`
- Python: `class`, `def`

Java, C++, C#은 `class`(dynamic module 정의)와 type(값의 집합 정의)을 구분하지 못하므로 OOP 용어를 특히 조심한다. 굳이 "상속"을 다뤄야 하면 implementation inheritance는 subclassing(`extends`), interface inheritance는 subtyping(`implements`)으로 나눠 쓴다.

### 6. 처음 나오는 약어는 풀어 쓴다

처음 나올 때 "CSS (Cascading Style Sheets)", "CDN (Content Delivery Network)"처럼 풀어 쓰고, 그다음부터는 약어만 쓴다.

## 문체

- 실제 예시와 코드를 들어 설명한다.
- 측정값, test 결과, 문서 근거로 주장을 받친다.
- 무엇을 했는지만이 아니라 왜 그렇게 정했는지 맥락을 함께 쓴다.
- 코드 용어는 backtick으로 감싼다. 예: `font-family`, `@font-face`, `pyftsubset`
