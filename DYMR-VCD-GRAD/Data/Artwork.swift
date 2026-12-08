//
//  Artwork.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/12/26.
//

import Foundation

struct Project: Identifiable {
    let id: UUID = .init()

    private struct ArtworkDefinition {
        let artistIndex: Int
        let title: String
        let descriptionIndex: Int
        let artworkType: String
        let year: Int
        let imagePrefix: String
        let imageCount: Int
    }

    private let descriptions: [String] = [
        "나뚜루 자연의 본질과 오랜 전통을 바탕으로 유기적인 곡선형 그래픽과 현대적 비주얼 시스템을 도입하였습니다. 고전적이고 정형화된 틀에서 벗어나 젊은 소비자층을 타겟으로 브랜드의 정체성을 현대적으로 재정립하여, 나뚜루만의 차별화된 브랜드 경험을 디자인하였습니다.",
        "심야통신은 일상 속 익숙한 공간에 남겨진 낯선 소리와 설명할 수 없는 현상을 익명의 제보로 기록하는 가상의 심야 라디오 프로그램입니다. 웹사이트와 인쇄물을 통해 사라지지 않은 감정과 기억이 소리와 신호로 다시 나타나는 방송 경험을 구현하였습니다.",
        "REEVEIN STUDIOS는 덴마크를 기반으로, 오래도록 소장 할 수 있는 플로럴·보태니컬 오브제를 제작하는 하이엔드 디자인 스튜디오이다. 본 프로젝트는 REEVEIN STUDIOS의 실험적이고 조형적인 브랜드 특성을 재해석한 리브랜딩 프로젝트이다. 꽃과 식물의 형태를 단순화·재조합하여 독창적인 그래픽 시스템을 개발하고, 이를 로고와 포스터, 패키지 등 다양한 매체에 확장하였다.",
        "CLICK은 혼자 일하는 사람들이 자신만의 작업 리듬을 만들어갈 수 있도록 돕는 리추얼 문구·리빙 브랜드이다. 우리는 해야 할 일을 인지하면서도 쉽게 시작하지 못하거나, 어렵게 시작한 집중이 금세 흐트러지는 순간을 경험한다. CLICK은 이러한 일상의 어려움에 주목해, 혼자 일하는 사람들이 자신만의 작업 리듬을 만들어갈 수 있도록 완벽한 시작이나 끊임없는 집중을 요구하는 대신, 자신의 속도로 하루를 시작하고 이어가며 마무리하는 경험을 제안한다.",
        "소로시는 '물건은 만들어진 순간이 아니라, 함께한 시간 속에서 완성된다'는 관점에서 출발한 라이프스타일 도자기 브랜드입니다. 매일 쓰는 그릇에 쌓이는 흔적을 낡음이 아닌 가치로 해석했습니다. 제품을 완성된 결과물로 보지 않고, 사용하는 사람의 일상이 더해지며 비로소 완성되는 존재로 표현하고자 했습니다.",
        "2026 동양미래대학교 시각디자인과 졸업전시 도록입니다. 기존의 과목별 작품 소개 방식에서 벗어나 2학년과 4학년 학생들의 작품을 한 권에 담고, 학생 개개인의 작업이 중심이 되도록 구성했습니다. 통일된 그리드와 레이아웃을 바탕으로 작품마다 가진 개성이 드러나도록 하였으며, 학생들이 쌓아온 시간과 노력을 하나의 기록으로 남기고자 했습니다.",
        "일광전구의 빛과 그림자에서 출발해, 조명이 공간을 변화시키는 방식을 재해석한 리브랜딩 프로젝트입니다. ‘빛을 만들고, 공간의 그림자를 빚다’를 슬로건으로 빛의 확산은 유연한 곡선으로, 그림자의 형태는 선명한 실루엣으로 표현했습니다. 블랙과 화이트를 중심으로 로고와 그래픽 시스템을 설계했습니다. 이를 패키지, 인쇄물, 공간 사인에 적용해 브랜드의 시각적 정체성을 확장하고 일관된 브랜드 경험을 제안했습니다.",
        "MYRIAD는 하나의 길을 정하지 못한 순간에도, 자신의 경험 속에서 새로운 가능성을 발견하도록 돕는 자기 탐색 브랜드다. ‘무수히 많은 것들’이라는 이름 아래, 버섯과 균사의 구조를 통해 여러 방향으로 뻗어나가고 연결되는 삶을 표현한다. 책을 읽고 질문에 답하며 경험을 기록하는 과정에서, 나의 이야기로 시작한 세계가 당신의 이야기로 이어진다.",
        "《분노의 도로》는 CG 없이 실제 차를 부수고 사람이 매달려서 찍은 영화다. 그래서 감상문 대신 설계도를 만들기로 했다. 밀러가 실물로 찍었으니 나도 실물을 다루는 형식으로 가자는 생각이었다. 차를 뜯어보듯 영화를 뜯어보는 청사진.",
        "삼성화재 ‘보험 선물하기’는 소액 보험을 가족이나 친구에게 선물처럼 보낼 수 있는 서비스입니다. 다양한 가격대와  2030세대에 맞춘 상품 라인업, 간편한 가입 절차를 이미 갖추고 있었지만 서비스 자체를 아는 사람이 적었고, KOSAC 한국대학생광고경진대회는 이 서비스를 2030세대에게 활성화하는 것을 과제로 제시했습니다. 저희는 2030세대가 보험 선물하기를 외면한 것이 아니라 접해본 적이 없다는 점에 주목했습니다. 보험이라는 단어가 주는 심리적 거리감과 손에 잡히지 않는 형태 때문에 ‘선물’의 선택지로 떠올려지지 않는다고 판단했고, 설명하는 광고로는 이 거리를 좁힐 수 없다고 보았습니다. 이에 [캠페인 코어]를 중심으로 정립하고, 직접 보험을 선물해보는 팝업 경험과 이를 확산하는 옥외 매체, 그리고 실제 서비스로 이어지는 동선까지 하나의 브랜드 경험으로 설계했습니다.",
        "프로젝트 11 상세설명",
        "프로젝트 12 상세설명",
    ]

    private let definitions: [ArtworkDefinition] = [
        ArtworkDefinition(artistIndex: 0, title: "Natuur Rebranding", descriptionIndex: 0, artworkType: "리브랜딩", year: 2026, imagePrefix: "sumin-01", imageCount: 8),
        ArtworkDefinition(artistIndex: 0, title: "심야통신 (00.0 MHz)", descriptionIndex: 1, artworkType: "브랜딩", year: 2026, imagePrefix: "sumin-02", imageCount: 10),
        ArtworkDefinition(artistIndex: 1, title: "리빈스튜디오", descriptionIndex: 2, artworkType: "리브랜드 디자인", year: 2026, imagePrefix: "shinhee-01", imageCount: 10),
        ArtworkDefinition(artistIndex: 1, title: "클릭", descriptionIndex: 3, artworkType: "브랜딩 · 제품 디자인", year: 2026, imagePrefix: "shinhee-02", imageCount: 10),
        ArtworkDefinition(artistIndex: 2, title: "Sorosi", descriptionIndex: 4, artworkType: "브랜딩", year: 2026, imagePrefix: "hanbee-01", imageCount: 9),
        ArtworkDefinition(artistIndex: 2, title: "2026년 동양미래대학교 시각디자인과 졸업전시 도록", descriptionIndex: 5, artworkType: "편집디자인", year: 2026, imagePrefix: "hanbee-02", imageCount: 5),
        ArtworkDefinition(artistIndex: 3, title: "일광전구 리브랜딩", descriptionIndex: 6, artworkType: "리브랜딩 디자인", year: 2026, imagePrefix: "songyi-01", imageCount: 6),
        ArtworkDefinition(artistIndex: 3, title: "MYRIAD", descriptionIndex: 7, artworkType: "브랜딩 · 제품 디자인", year: 2026, imagePrefix: "songyi-02", imageCount: 8),
        ArtworkDefinition(artistIndex: 4, title: "MADMAX", descriptionIndex: 8, artworkType: "인포그래픽 디자인", year: 2026, imagePrefix: "jihwan-01", imageCount: 11),
        ArtworkDefinition(artistIndex: 4, title: "Lucky#", descriptionIndex: 9, artworkType: "광고 디자인", year: 2026, imagePrefix: "jihwan-02", imageCount: 7),
    ]

    var artworkList: [Artwork] {
        definitions.map { def in
            Artwork(
                artist: ArtistList.shared.artistList[def.artistIndex],
                title: def.title,
                description: descriptions[def.descriptionIndex],
                artworkType: def.artworkType,
                year: def.year,
                imageNames: Array(1...def.imageCount).map {
                    String(format: "%@-%02d", def.imagePrefix, $0)
                }
            )
        }
    }
}

struct Artwork: Identifiable {
    let id: UUID = .init()
    let artist: ArtistData
    let title: String
    let description: String
    let artworkType: String
    let year: Int
    let imageNames: [String]
}
