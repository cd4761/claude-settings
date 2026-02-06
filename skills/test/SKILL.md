# Test Skill

Playwright E2E 테스트를 실행하고 결과를 분석하는 스킬입니다.

## 사용법

```
/test              # 모든 테스트 실행
/test <파일명>     # 특정 테스트 파일 실행
/test --ui         # UI 모드로 실행
```

## 실행 절차

1. **테스트 실행**
   ```bash
   npx playwright test [파일명] --reporter=list
   ```

2. **헤드리스 모드 이슈 처리**
   - 유니코드 인코딩 문제 발생 시: ASCII 대안으로 어설션 수정
   - CSS 로딩 실패: 시각적 테스트가 아닌 경우 무시
   - 스타일 관련 실패는 기록하되 차단하지 않음

3. **결과 보고**
   - 통과/실패한 테스트 목록 (파일 경로 포함)
   - 실패한 테스트의 에러 메시지
   - 헤드리스 모드 관련 이슈 별도 표시

## 헤드리스 모드 알려진 이슈

| 이슈 | 증상 | 해결책 |
|------|------|--------|
| 유니코드 인코딩 | ✓, ✗ 등이 깨짐 | 'success', 'failed' 텍스트 사용 |
| CSS 미로드 | 스타일 미적용 | 기능 테스트에 집중, 시각적 검증 분리 |
| 폰트 미로드 | 텍스트 크기 다름 | 정확한 픽셀 비교 피하기 |

## 실패 시 디버깅

1. `--headed` 옵션으로 브라우저 표시하며 재실행
2. `--debug` 옵션으로 단계별 실행
3. 스크린샷 확인: `test-results/` 디렉토리
4. 트레이스 확인: `npx playwright show-trace trace.zip`

## 테스트 작성 가이드라인

```typescript
// GOOD: ASCII 텍스트 사용
await expect(status).toHaveText('success')
await expect(button).toBeVisible()

// BAD: 유니코드 문자 사용 (헤드리스에서 깨질 수 있음)
await expect(status).toHaveText('✓')
```

## 관련 명령어

- `npm run dev` - 개발 서버 시작 (테스트 전 필요)
- `npx playwright install` - 브라우저 설치
- `npx playwright codegen` - 테스트 코드 생성기
