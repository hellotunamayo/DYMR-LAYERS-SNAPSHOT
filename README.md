# 동양미래대학교 2026년 시각디자인과 4학년 졸업작품 온라인 전시 도록

SwiftUI 기반 iOS 앱으로 구현된 동양미래대학교 시각디자인과 2026년 4학년 졸업작품 전시, 디자이너 프로필, 프로젝트 포트폴리오, 온라인 방명록을 포함한 전시 작품 소개 인터페이스입니다.

## 참가 디자이너 및 프로젝트

| | 디자이너 | 영어명 | 이메일 | 프로젝트 |
|---|---|---|---|---|
| ![songyi](./assets/songyi2.png) | 김송이 | Kim Songyi | son***@gmail.com | 일광전구 리브랜딩, MYRIAD |
| ![songyi](./assets/shinhee2.png) | 김신희 | Kim Shinhee | shi***@naver.com | 리빈스튜디오, 클릭 |
| ![songyi](./assets/jihwan2.png) | 유지환 | Yoo Jihwan | yoo***@gmail.com | MADMAX, Lucky# |
| ![songyi](./assets/hanbi2.png) | 이한비 | Lee Hanbi | lhb***@naver.com | Sorosi, 동양미래대학교 시각디자인과 졸업전시 도록 |
| ![songyi](./assets/sumin2.png) | 정수민 | Jung Sumin | sum***@gmail.com | Natuur Rebranding, 심야통신 (00.0 MHz) |

## 지도교수

| | 이름 | 이메일 |
|-|---|---|
| ![yoo](./assets/pepe-professor.png) | 유민영 | y***@*******.com |

## Preview

|1|2|3|
|---|---|---|
|![image](./assets/Frame_2.jpg)|![image](./assets/Frame_3.jpg)|![image](./assets/Frame_4.jpg)|

|4|5|6|
|---|---|---|
|![image](./assets/Frame_6.jpg)|![image](./assets/Frame_7.jpg)|![image](./assets/Frame_9.jpg)|

## 주요 기능

- **홈 화면** — 전시소개, 학과소개 정보 제공 (WaruruView 애니메이션 배경)
- **디자이너 & 프로젝트** — 5명의 졸업생 디자이너 프로필 및 작품 포트폴리오 브라우징
- **방명록** — 온라인 방명록 작성/조회 시스템 (REST API 연동)

## 기술 스택

| Category | Tech |
|---|---|
| Language | Swift 6 |
| Framework | SwiftUI |
| Architecture | MVVM (Singleton data store, async API service) |
| API | RESTful JSON (URLSession, Codable) |
| API Backend | 비공개 (별도 제공) |

## 프로젝트 구조

```
DYMR-VCD-GRAD/
├── DYMR-VCD-GRAD/
│   ├── DYMR_VCD_GRADApp.swift      # 앱 진입점 (TabView 기반 네비게이션)
│   ├── Data/
│   │   ├── Artist.swift            # ArtistData 모델 + ArtistList singleton (5명)
│   │   └── Artwork.swift           # Artwork 모델 + Project singleton (10개 프로젝트)
│   ├── Service/
│   │   └── APIService.swift        # 방명록 REST API 클라이언트
│   ├── View/
│   │   ├── MainView.swift          # 홈 (전시/학과 소개 버튼)
│   │   ├── ExhibitionIntroView.swift
│   │   ├── DivisionIntroView.swift
│   │   ├── ArtistListView.swift    # 디자이너 목록
│   │   ├── ArtistProfileView.swift # 디자이너 상세 프로필
│   │   ├── ArtistListSubview.swift
│   │   ├── ProjectListView.swift   # 프로젝트 목록
│   │   ├── ProjectDetailView.swift # 프로젝트 상세
│   │   ├── WaruruView.swift        # 애니메이션 배경
│   │   └── guestbook/
│   │       ├── ArtistGuestbookListView.swift
│   │       ├── GuestbookContentView.swift
│   │       ├── GuestbookElementFallingView.swift
│   │       ├── GuestbookElementFallingViewModel.swift
│   │       └── WriteGuestbookView.swift
│   ├── Components/
│   │   ├── ButtonComponent.swift   # 재사용 버튼 컴포넌트
│   │   └── Extension.swift         # SwiftUI 확장
│   └── Assets.xcassets/            # 디자이너 및 작품 이미지 자산
```

## API 엔드포인트

| 메서드 | 엔드포인트 | 설명 |
|---|---|---|
| `GET` | `/api/guestbook?receiver={id}` | 방명록 목록 조회 (수신자별 필터) |
| `GET` | `/api/guestbook/{id}` | 단일 방명록 조회 |
| `POST` | `/api/guestbook` | 방명록 작성 |

### 요청 헤더
- `Content-Type`: `application/json`
- `api-key`: API 인증 키 (별도 제공)

## 라이선스

모든 아트워크에 대한 권리는 개별 작가 자신에게 있습니다.
