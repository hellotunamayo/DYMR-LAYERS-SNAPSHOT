//
//  Artists.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 10/19/26.
//

import UIKit
import SwiftUI

struct ArtistData: Identifiable {
    let id: UUID = .init()
    let imageName: String
    let name: String
    let email: String
    let englishName: String
    let introductionText: String
    let flavorTextTitle: String
    let flavorText: String
    let interest: [String]
    let socialNetwork: [[String:String]]
    let color: Color
}

final class ArtistList {
    static let shared = ArtistList()
    private let email: [String] = [
        "sum***@gmail.com", //수민
        "shi***@naver.com", //신희
        "lhb***@naver.com", //한비
        "son***@gmail.com", //송이
        "yoo***@gmail.com", //지환
    ]
    private let flavorTextTitle: [String] = [
        "Bringing Brands into Focus.", //수민
        "Dig Deep. Break Free. Bring Together.", //신희
        "B:CAUSE", //한비
        "Exploring Ideas, Shaping Design.", //송이
        "From a single whY to a solid entitY." //지환
    ]
    private let flavorText: [String] = [
        "일상에서 발견한 작은 질문과 사용자의 반응을 관찰해 디자인의 출발점으로 삼습니다. 복잡한 아이디어를 선명한 비주얼 시스템으로 정리하고, 브랜드와 사용자를 연결하는 경험을 설계하는 BX 디자이너를 지향합니다.", //수민
        "집요하게 본질을 탐구하고, 과감하게 경계를 돌파하며, 서로 다른 가능성을 하나의 시선으로 아우릅니다. 브랜드가 가진 고유한 가치를 발견하고, 이를 시각적 언어와 사용자 경험으로 연결합니다. 단순히 보기 좋은 디자인을 넘어, 사람들의 일상에 의미 있는 경험을 남기는 디자인을 지향합니다.", //신희
        "디자인의 출발점에서 ‘왜’라는 질문을 던지고, 그 이유를 찾아가는 과정을 중요하게 생각합니다. 정보의 구조와 시각적 표현을 통해 복잡한 내용을 명확하게 전달하고, 사용자의 이해와 경험을 고려합니다. 단순히 시각적인 완성도를 높이는 데 그치지 않고, 모든 디자인적 선택에 분명한 이유와 목적을 담고자 합니다.", //한비
        "작은 질문에서 출발해 여러 가능성을 탐색하며 디자인의 방향을 찾아갑니다. 새로운 시도와 의견을 유연하게 받아들이고, 목적에 맞는 표현을 고민합니다. 색과 형태를 실험하고 세부 요소를 다듬어 완성도를 높입니다.", //송이
        "일상에서 발견한 작은 질문과 사용자의 반응을 관찰해 디자인의 출발점으로 삼습니다. 복잡한 아이디어를 선명한 비주얼 시스템으로 정리하고, 브랜드와 사용자를 연결하는 경험을 설계하는 BX 디자이너를 지향합니다4." //지환
    ]
    private let colors: [Color] = [
        .init(uiColor: UIColor(red: 246/255, green: 234/255, blue: 108/255, alpha: 1.0)), //수민
        .init(uiColor: UIColor(red: 228/255, green: 122/255, blue: 168/255, alpha: 1.0)), //신희
        .init(uiColor: UIColor(red: 100/255, green: 185/255, blue: 132/255, alpha: 1.0)), //한비
        .init(uiColor: UIColor(red: 178/255, green: 153/255, blue: 204/255, alpha: 1.0)), //송이
        .init(uiColor: UIColor(red: 247/255, green: 218/255, blue: 228/255, alpha: 1.0)) //지환
    ]
    private let interests: [[String]] = [
        ["Focus", "Experience", "Identity"], //수민
        ["Brand Strategy", "Visual Identity", "BX"], //신희
        ["Interaction", "UI/UX", "Editorial"], //한비
        ["BX", "Visual Identity", "UX"], //송이
        ["anomalY", "symmetrY", "entitY"], //지환
    ]
    private let socialNetwork: [[[String:String]]] = [
        [["Behance": "https://www.behance.net/****"], ["Instagram": "https://www.instagram.com/****"], ["LinkedIn":"https://www.linkedin.com/in/****"]], //수민
        [["Behance":"https://www.behance.net/****"], ["Instagram": "https://www.instagram.com/****"]], //신희
        [["LinkedIn":"https://www.instagram.com/****"], ["Behance": "https://www.behance.net/****"]], //한비
        [["Behance": "https://www.behance.net/****"], ["Instagram": "https://www.instagram.com/****"], ["LinkedIn":"https://www.linkedin.com/in/****"]], //송이
        [["Behance":"https://www.behance.net/****"], ["Instagram": "https://www.instagram.com/****"]], //지환
    ]
    var artistList: [ArtistData] = []
    
    init() {
        artistList = [
            ArtistData(imageName: "sumin", name: "정수민", email: email[0], englishName: "Jung Sumin", introductionText: "최종_최최종_졸업",
                       flavorTextTitle: self.flavorTextTitle[0], flavorText: self.flavorText[0],
                       interest: self.interests[0], socialNetwork: self.socialNetwork[0], color: self.colors[0]),
            
            ArtistData(imageName: "shinhee", name: "김신희", email: email[1], englishName: "Kim Shinhee", introductionText: "끝이라고 생각했던 이 순간이,\n또 다른 시작이 되기를 바랍니다.",
                       flavorTextTitle: self.flavorTextTitle[1], flavorText: self.flavorText[1],
                       interest: self.interests[1], socialNetwork: self.socialNetwork[1], color: self.colors[1]),
            
            ArtistData(imageName: "hanbi", name: "이한비", email: email[2], englishName: "Lee Hanbi", introductionText: "진짜 끄읏:D",
                       flavorTextTitle: self.flavorTextTitle[2], flavorText: self.flavorText[2],
                       interest: self.interests[2], socialNetwork: self.socialNetwork[2], color: self.colors[2]),
            
            ArtistData(imageName: "songyi", name: "김송이", email: email[3], englishName: "Kim Songyi", introductionText: "샛길에서 유연하게 가능성을 찾는 송이버섯 같은 디자이너",
                       flavorTextTitle: self.flavorTextTitle[3], flavorText: self.flavorText[3],
                       interest: self.interests[3], socialNetwork: self.socialNetwork[3], color: self.colors[3]),
            
            ArtistData(imageName: "jihwan", name: "유지환", email: email[4], englishName: "Yoo Jihwan", introductionText: "항상 Y라고 질문하는 디자이너 유지환입니다.",
                       flavorTextTitle: self.flavorTextTitle[4], flavorText: self.flavorText[4],
                       interest: self.interests[4], socialNetwork: self.socialNetwork[4], color: self.colors[4]),
        ]
    }
}
