//
//  ExhibitionIntroView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/14/26.
//

import SwiftUI

struct ExhibitionIntroView: View {
    var body: some View {
        ScrollView {
            overviewSection
            identitySection
            visitSection
        }
    }

    // MARK: - Overview
    private var overviewSection: some View {
        VStack(alignment: .leading) {
            SectionHeader(number: "01", title: "OVERVIEW")

            Text("LAYERS : 축적된 시간,\n펼쳐질 가능성")
                .fontWeight(.bold)
                .lineHeight(.exact(points: 24 * 1.5))
                .font(Font.VCExtraLarge)

            InfoSection(rows: [
                InfoRow(label: "전시명", value: "LAYERS", isTop: true),
                InfoRow(label: "슬로건", value: "축적된 시간, 펼쳐질 가능성"),
                InfoRow(label: "메시지", value: "각자의 시간이 쌓여 하나의 전시가 되고, 또 다른 가능성으로 연결됩니다", isBottom: true, multiLine: true, lineLimit: 3)
            ])

            Text("LAYERS는 여러 겹이 쌓여 하나의 완성된 형태를 이루는 구조를 의미합니다. 각각의 레이어는 시간과 경험, 성장의 흔적을 담고 있으며, 독립된 과정들이 모여 하나의 결과를 만들어내는 축적의 가치를 상징합니다.")
                .font(Font.VCSmall)
                .lineHeight(.exact(points: 14 * 1.5))
                .padding(.vertical)

            Text("졸업이라는 새로운 출발점에서, 각자의 시간이 축적되어 오늘의 결과를 이루었음을 이야기하며 앞으로 이어질 또 다른 성장의 레이어를 향한 시작을 담았습니다.")
                .font(Font.VCSmall)
                .lineHeight(.exact(points: 14 * 1.5))
        }
        .padding()
        .padding(.bottom, 30)
    }

    // MARK: - Identity
    private var identitySection: some View {
        VStack(alignment: .leading) {
            SectionHeader(number: "02", title: "IDENTITY")

            Text("분리되고 연결되는 획, \n쌓여가는 레이어")
                .fontWeight(.bold)
                .lineHeight(.exact(points: 24 * 1.5))
                .font(Font.VCExtraLarge)
                .padding(.bottom, 15)

            MediaSection(title: "로고", description: "분리되고 연결되는 획으로, 쌓여가는 시간을 표현했어요.", imageName: "intro-logo")
                .padding(.bottom, 30)

            MediaSection(title: "그래픽 모티프", description: "원본 비율과 컬러를 유지한 채 잘라 쓰는 확장형 그래픽이에요.", imageName: "rainbow")
        }
        .padding()
        .padding(.bottom, 30)
    }

    // MARK: - Visit
    private var visitSection: some View {
        VStack(alignment: .leading) {
            SectionHeader(number: "03", title: "VISIT")

            Text("B1F DM갤러리에서\n만나요")
                .fontWeight(.bold)
                .lineHeight(.exact(points: 24 * 1.5))
                .font(Font.VCExtraLarge)
                .padding(.bottom, 15)

            InfoSection(rows: [
                InfoRow(label: "전시 기간", value: "2026. 11. 19(목) – 11. 24(화)", isTop: true),
                InfoRow(label: "관람 시간", value: "09:30 – 18:30"),
                InfoRow(label: "오프닝", value: "11. 19(목) 14:00", multiLine: true, lineLimit: 3),
                InfoRow(label: "장소", value: "서울 구로구 경인로 445 동양미래대학교 6호관 B1F DM갤러리", isBottom: true, multiLine: true, lineLimit: 3)
            ])

            MediaSection(title: "전시 공간 맵", description: "", imageName: "venuemap")
                .padding(.top, 20)
        }
        .padding()
    }
}

// MARK: - Reusable Components
struct InfoRow: View {
    let label: String
    let value: String
    let isTop: Bool
    let isBottom: Bool
    let multiLine: Bool
    let lineLimit: Int?

    init(label: String, value: String, isTop: Bool = false, isBottom: Bool = false, multiLine: Bool = false, lineLimit: Int? = nil) {
        self.label = label
        self.value = value
        self.isTop = isTop
        self.isBottom = isBottom
        self.multiLine = multiLine
        self.lineLimit = lineLimit
    }

    var body: some View {
        VStack(alignment: .leading) {
            if isTop {
                Rectangle().fill(.black).frame(height: 1)
            }

            HStack(alignment: .top) {
                Text(label)
                    .foregroundStyle(Color.VCLightGray)
                    .frame(width: 80, alignment: .leading)
                Text(value)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(maxWidth: .infinity, maxHeight: 40, alignment: .leading)

            if !isBottom {
                Rectangle().fill(Color.VCLightGray).frame(height: 1)
            }
        }
    }
}

struct InfoSection: View {
    let rows: [InfoRow]

    var body: some View {
        VStack(alignment: .leading) {
            ForEach(rows.indices, id: \.self) { index in
                rows[index]
            }
        }
        .font(Font.VCSmall)
        .frame(maxWidth: .infinity)
    }
}

struct MediaSection: View {
    let title: String
    let description: String
    let imageName: String

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .fontWeight(.bold)
                .font(Font.VCMedium)
                .padding(.bottom, 1)

            if !description.isEmpty {
                Text(description).font(Font.VCSmall).padding(.bottom, 5)
            }

            Image(imageName)
                .resizable()
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
        }
    }
}

// MARK: - Preview
#Preview {
    ExhibitionIntroView()
}
