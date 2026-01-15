# 2026RNW - 문해력 진단 및 독서 성향 검사 플랫폼

전국독서새물결 독서 성향 검사 및 문해력 검사 웹 애플리케이션

## 프로젝트 개요

학년별(초3~고1) 학생들의 문해력을 정량적으로 측정하고, 결과에 기반한 맞춤형 도서 및 학습 처방을 제공하는 교육 플랫폼입니다.

## 기술 스택

* **Framework**: Ruby on Rails 8.1
* **Frontend**: Hotwire (Turbo + Stimulus), Tailwind CSS
* **Database**: PostgreSQL (Supabase)
* **Authentication**: Devise
* **Charts**: Chart.js

## 시스템 요구사항

* Ruby version: 3.3+
* Rails version: 8.1+
* PostgreSQL: 15+

## 설치 및 실행

### 1. 의존성 설치

```bash
bundle install
```

### 2. 데이터베이스 설정

```bash
# 데이터베이스 생성
bin/rails db:create

# 마이그레이션 실행
bin/rails db:migrate

# 시드 데이터 추가 (선택사항)
bin/rails db:seed
```

### 3. 개발 서버 실행

```bash
bin/dev
```

애플리케이션이 `http://localhost:3000`에서 실행됩니다.

## 주요 기능

- **학생 포털**: 진단 평가 응시, 결과 리포트 조회, 맞춤형 도서 추천
- **교사 포털**: 학급 관리, 통계 대시보드, 학생 계정 관리
- **학부모 포털**: 자녀 진단 결과 조회, 독서 지도 가이드
- **관리자 포털**: 문항 관리, 계약 관리, 통계 분석

## 문서

자세한 기술 사양 및 디자인 가이드는 `docs/` 폴더를 참조하세요:

- [PRD (제품 요구사항 문서)](docs/prd.md)
- [TRD (기술 요구사항 문서)](docs/trd.md)
- [디자인 시스템 가이드](docs/design.md)

## 라이선스

All rights reserved.
