---
name: workbook-authoring
description: >
  Guidelines and conventions for authoring, structuring, and reviewing workbook files
  (workbook-*.md). Covers naming conventions, 4 pedagogical tags ([해보기], [맞히기],
  [채우기], [엮기]), dialogue patterns (mentor-student), workbook independence,
  and review checklists. Use whenever writing, editing, or auditing workbooks.
---

# Workbook 제작 실무 규칙

이 문서는 `pedagogical-principles` 스킬(`../pedagogical-principles/SKILL.md`)의 교수 설계 원칙과 `technical-writing` 스킬(`../technical-writing/SKILL.md`)의 기술 글쓰기 규칙을 `workbook-*.md` 작성에 구체화한 실무 지침이다.

## 1. 파일 이름

- `workbook-CHAPTER-SECTION-SUBSECTION-TOPIC.md` 형식을 따른다.
- SUBSECTION은 생략할 수 있다.
  - 예시: `workbook-02-03-01-vocabulary.md`
  - 예시: `workbook-02-00-prerequisite.md`

## 2. 기본 구조

1. 제목(Title)에서 학습할 내용을 분명히 밝힌다.
2. 선행 학습 안내(Prerequisite)에서 이전 workbook과의 연결을 밝혀 Spacing(분산 학습)을 유도한다.
3. 시작 코드(Starting Code)에서 실습 시작 기준 코드를 준다.
4. 단계별 진행(Step-by-Step Progression)에서는 '단계 N' 제목 아래 멘토-수련생 대화와 미션을 배치한다.
5. 토론(Discussion)에서는 `[토론]` 섹션에 예측, 표 채우기 등 스스로 개념을 끌어내는 과제를 둔다(교수 설계 원칙 4절).
6. 마무리(Wrap-up)에서는 `[엮기]` 미션으로 전체 내용을 하나로 엮는 프로그램을 처음부터 작성하게 한다(교수 설계 원칙 3절).

## 3. 대화 (Dialogue)

- 대화는 `**멘토**:`와 `**수련생**:` 형식으로 쓴다.
- 멘토는 직접 답을 알려주지 않고 질문을 던져 수련생이 스스로 해결책을 찾도록 돕는다 (Flipped Learning).
- 대화는 바로 이어질 `[미션]`을 할 동기와 맥락을 주어야 한다.

## 4. 미션 딱지 (Pedagogical Tags)

개별 미션에는 교수법 의도를 드러내는 딱지를 붙인다. 딱지는 단계(stage)가 아니라 유형(type)이며, 한 workbook 안에서 상황에 맞게 교차 배치한다.

| 딱지 | 영문명 | 하는 일 | 교육학 근거 |
|---|---|---|---|
| `[해보기]` | Discovery | 설명 없이 먼저 실행. error나 의문을 만난 뒤 원인을 탐색 | Productive Failure (Kapur, 2008) |
| `[맞히기]` | Prediction | 코드를 실행하기 전 출력을 예측하고, 실행 결과와 대조 | Prediction Effect (Liew & Howe, 1993) |
| `[채우기]` | Generation | `???`나 빈 구조만 받고 핵심 로직을 스스로 작성 | Generation Effect (Slamecka & Graf, 1978) |
| `[엮기]` | Synthesis | 앞서 배운 요소를 엮어 하나의 완결된 프로그램을 처음부터 작성 | Bloom's Taxonomy의 Create 단계 (Anderson & Krathwohl, 2001) |

### 표기 형식

미션 제목 뒤에 단계 번호를 붙여 식별한다:

```markdown
### [해보기] 2-a
아래 코드를 실행해보세요.

### [채우기] 3-a
error 원인을 바탕으로 코드를 완성해보세요.

### [맞히기] 8-a
실행하기 전, 콘솔에 출력될 값을 먼저 적어보세요.

### [엮기] 9-a
외부 코드를 참고하지 말고, 지금까지 작성한 module을 하나로 엮어 프로그램을 완성하세요.
```

### 딱지 배치 규칙

1. `[해보기]`는 `[채우기]`보다 먼저 두어, 설명 전에 시도와 실패가 먼저 오게 한다(Flipped Learning).
2. `[엮기]` 통합 미션은 workbook 마무리 직전에 배치한다.
3. 같은 API나 패턴이 두 번째 나오면 Scaffolding을 줄인다. 뼈대나 힌트를 덜 주거나 `[엮기]` 수준으로 올린다.
4. 이론을 설명할 자리에는 설명 대신 `[토론]` 섹션에 `[맞히기]`를 두어 수련생이 결과를 먼저 예측하게 한다.

## 5. 용어와 빈칸

- 프로그래밍 용어는 `technical-writing` 스킬에 따라 원어로 쓴다(예: `python`, `class`, `token`).
- `???` placeholder를 쓸 때 답의 구조나 힌트를 지나치게 드러내지 않는다.

## 6. Workbook 독립성 (Independence)

Workbook은 외부 정답 코드 파일(예: `c02.py`, `c0205.py`)에 의존해서는 안 된다.

- `from c02 import ...`처럼 외부 정답을 가져오지 않고, 수련생이 앞 단계에서 직접 작성한 함수를 복사해 오거나 이어서 쓰도록 유도한다.
- 수련생이 workbook을 따라가며 작성한 코드가 그 자체로 온전히 작동하는 프로그램이어야 한다. 정답 파일은 멘토와 검토자의 내부 참조용으로만 둔다.

---

## 7. Workbook 검토용 체크리스트

Workbook을 제작하거나 수정한 뒤 아래 항목을 검증한다:

- [ ] 마무리 직전에 통합 미션(`[엮기]`)이 있는가?
- [ ] Recipe 패턴(`설명 -> 따라하기`)을 깨는 `[해보기]`가 최소 1개 이상 있는가?
- [ ] Recipe 패턴이 연속 3개 이상 이어지지 않는가?
- [ ] `???` placeholder가 정답 구조를 너무 노출하지 않는가?
- [ ] `[토론]` 섹션에 예측(`[맞히기]`)이나 표 채우기처럼 스스로 개념을 끌어내는 과제가 있는가?
- [ ] 뒤로 갈수록 Scaffolding(도움닫기)이 줄어드는가?
- [ ] 이전 workbook의 개념을 다시 상기하는 Spacing 요소가 있는가?
- [ ] `technical-writing` 스킬의 용어와 문체 규칙을 따르는가?
- [ ] 수련생이 외부 정답 코드 파일에 의존하지 않고 독립적으로 코드를 완성할 수 있는가?
