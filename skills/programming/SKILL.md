---
name: programming
description: >
  Read BEFORE writing, editing, refactoring, or reviewing code in any language.
  Covers core principles (guard clauses, boundary defense, immutability,
  error context, idempotency, test-first) and coding workflow (codebase check,
  bug reproduction before fixing, tradeoff comparison and branch isolation,
  rollback/verification prep, surgical diffs, full regression testing, and
  stopping on unexpected blockers).
---

# General Programming Standards

모든 언어(Python, Shell, Java, Rust, TypeScript 등)의 코드 작성, 리팩토링, 코드 리뷰 시 지켜야 할 범용 기본 원칙이다.
언어별 전용 스킬(`shell-standards`, `java-defaults` 등)은 이 공통 원칙을 바탕으로 언어 환경에 맞게 구체화한다.

## 1. Core Philosophy

1. **Defensive by Default**: 가정하지 않고 조기에 검증한다. 입력값, 의존성, 시스템 상태를 시작부에서 확인(Guard clauses)하고 실패 시 빠르게 알린다(Fail Fast).
2. **Verbose on Errors**: error가 났을 때는 원인과 맥락(debugging 정보)을 충분히 보존하고 명시적으로 드러낸다. error를 조용히 삼키지 않는다.
3. **Immutability & Side Effect Control**: 공유 가변 상태를 피하고 불변 데이터와 순수 함수를 기본으로 둔다. 상태 변경이 필요하면 범위를 최소로 좁힌다.
4. **Idempotency & Clean-up**: 같은 연산을 반복해도 부작용이 없어야 하며, 임시 파일·메모리·연결 등 사용한 자원은 안전하게 정리한다.

## 2. Implementation Rules

1. **Pre-condition & Boundary Defense**: 함수나 module 진입 시 null/nil, 빈 값, 경계값, type 유효성을 먼저 검증하고 조기 반환(Early Return)한다.
2. **Fail-Safe Defaults**: 알 수 없는 상태나 예외 분기에서는 시스템을 안전한 기본값(Safe fallback 또는 안전한 거부)으로 둔다.
3. **Test-First & Verifiability**: 코드를 짜기 전 검증 방법(unit test, repro case)을 먼저 확보하고, test하기 쉬운 작은 module로 나눈다.
4. **DRY & Standard Comments**: 코드가 명확히 드러내는 동작을 주석으로 중복 설명하지 않는다. 주석은 '어떻게'가 아니라 '왜(배경과 의도)'를 적는다. 한국어로 주석을 쓸 때는 `technical-writing` 스킬(`../technical-writing/SKILL.md`)의 전문 어휘·문체 규칙(영문 원어 표기, 모호한 OOP 용어 배제, 쉬운 말)을 따른다.
5. **Clear Naming**: 변수·함수·type 이름은 축약하지 않고 역할을 명확히 드러내며, 플랫폼 표준 스타일을 따른다.

## 3. Workflow

1. **Understand & Reproduce First**: 코드를 고치기 전에 관련 codebase와 의존성을 먼저 확인한다. bug fix라면 원인을 추측해 고치지 않고 먼저 문제를 재현해 실패하는 test case를 만든다.
2. **Compare Tradeoffs & Isolate Heavy Work**: 구현 방향이 갈릴 때는 구현 난이도, 유지보수성, side effect를 견주어 선택한다. 변경 범위가 크거나 되돌리기 부담스러운 작업은 별도 git branch로 격리해 진행하고 검증이 끝난 뒤 합친다.
3. **Prepare Verification & Rollback**: 코드나 시스템 상태를 크게 바꿀 때는 실행 전에 합격 기준(검증 명령 또는 test)과 원래 상태로 되돌리는 복원 경로를 먼저 챙긴다.
4. **Surgical Changes & Full Validation**: 목적과 무관한 코드는 건드리지 않고 필요한 부분만 최소 범위로 고친다. 수정 뒤에는 전체 test를 돌려 side effect가 없는지, 원래 요구사항과 의도에 맞는지 함께 확인한다.
5. **Stop on Unexpected Blockers**: 실행 중 계획이 틀어지거나 예상 밖의 실패, 제약이 나오면 억지로 우회하지 않고 멈춰 상황을 드러낸다.
