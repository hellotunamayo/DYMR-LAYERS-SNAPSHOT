//
//  DivisionIntroView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/14/26.
//

import SwiftUI

struct DivisionIntroView: View {
    @State private var selectedCategory: Category = .branding

    let features: [FeatureItem] = [
        FeatureItem(
            number: "01",
            title: "다양한 시각디자인 분야",
            description: "브랜딩, 디지털 마케팅, 디지털프로덕트디자인, 서비스디자인 등 시각디자인 분야 전반을 고루 접하는 교육과정"
        ),
        FeatureItem(
            number: "02",
            title: "실무중심형 프로젝트 수업",
            description: "현장경험이 풍부한 교수진과 함께하는 프로젝트식 수업"
        ),
        FeatureItem(
            number: "03",
            title: "디자인 이론 및 인성교육",
            description: "디자이너로서 소양과 윤리관을 갖추기 위한 이론 교육"
        )
    ]

    let careers: [CareerItem] = [
        CareerItem(icon: "tag", title: "브랜드 디자이너", subtitle: "BX / Brand Designer"),
        CareerItem(icon: "iphone.gen3.motion", title: "UI·UX 디자이너", subtitle: "UI / UX Designer"),
        CareerItem(icon: "book", title: "편집 디자이너", subtitle: "Editorial Designer"),
        CareerItem(icon: "bag", title: "패키지 디자이너", subtitle: "Package Designer"),
        CareerItem(icon: "play.circle", title: "모션그래픽 디자이너", subtitle: "Motion Designer"),
        CareerItem(icon: "cube", title: "3D 디자이너", subtitle: "3D Designer"),
        CareerItem(icon: "megaphone", title: "광고 디자이너", subtitle: "Advertising Designer"),
        CareerItem(icon: "paintpalette", title: "그래픽 디자이너", subtitle: "Graphic Designer")
    ]

    let companies = ["IT 업체", "게임 관련 업체", "출판사", "광고관련회사", "디지털미디어디자인회사", "서비스디자인 회사", "디지털프로덕트디자인 회사"]
    let certificates = ["시각디자인기사", "컴퓨터그래픽스운용기능사", "웹디자인기능사", "전자출판기능사", "멀티미디어전문가", "애니메이션전문가", "컬러리스트"]

    let talents: [TalentItem] = [
        TalentItem(number: "01", description: "창의적인 발상과 조형 감각으로 아이디어를 시각화하는 디자이너"),
        TalentItem(number: "02", description: "다양한 미디어를 유연하게 활용해 효과적으로 소통하는 디자이너"),
        TalentItem(number: "03", description: "실무 문제를 해결하고 사회적 책임을 실천하는\n전문성을 갖춘 디자이너")
    ]

    var body: some View {
        ScrollView {
            headerSection
            aboutSection
            talentSection
            collectionSection
            careerSection
            companiesSection
            certificatesSection
        }
    }

    // MARK: - Header
    private var headerSection: some View {
        VStack(alignment: .leading) {
            Text("VISUAL COMMUNICATION DESIGN")
                .font(Font.VCSmall)
                .foregroundStyle(Color.VCLightGray)
                .tracking(1.5)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 3)

            Text("다양한 시각디자인\n분야 속 실무형 디자이너")
                .fontWeight(.bold)
                .lineHeight(.exact(points: 24 * 1.5))
                .font(Font.VCExtraLarge)

            HStack(spacing: 8) {
                Badge(text: "2년제")
                Badge(text: "학사학위 전공심화과정")
            }
        }
        .padding()
    }

    // MARK: - About
    private var aboutSection: some View {
        VStack(alignment: .leading) {
            SectionHeader(number: "01", title: "ABOUT")

            Text("시각디자인학과")
                .fontWeight(.bold)
                .lineHeight(.exact(points: 24 * 1.5))
                .font(Font.VCExtraLarge)
                .padding(.bottom, 10)

            Text("시각디자인학과는 빠르게 변화하는 시각환경에 유기적으로 대응할 수 있는 비주얼 커뮤니케이터를 양성합니다.")
                .font(Font.VCSmall)
                .padding(.bottom, 10)
                .lineHeight(.exact(points: 14 * 1.5))

            Text("광고, 편집, 멀티미디어, 영상 등 시각디자인 분야 전반을 고루 접할 수 있는 교육과정을 운영하며, 창조적 발상 교육을 기반으로 실기교육과 이론교육을 병행합니다.")
                .font(Font.VCSmall)
                .lineHeight(.exact(points: 14 * 1.5))

            Text("학과 특성")
                .fontWeight(.bold)
                .lineHeight(.exact(points: 24 * 1.5))
                .font(Font.VCExtraLarge)
                .padding(.top, 30)
                .padding(.bottom, 10)

            ForEach(features, id: \.number) { feature in
                FeatureCard(item: feature)
            }
        }
        .padding()
        .padding(.top, 20)
    }

    // MARK: - Talent
    private var talentSection: some View {
        VStack(alignment: .leading) {
            SectionHeader(number: "02", title: "TALENT")

            Text("이런 디자이너로 성장해요")
                .fontWeight(.bold)
                .lineHeight(.exact(points: 24 * 1.5))
                .font(Font.VCExtraLarge)
                .padding(.bottom, 10)

            VStack(alignment: .leading) {
                Rectangle()
                    .fill(.black)
                    .frame(height: 1)

                ForEach(talents, id: \.number) { talent in
                    Rectangle()
                        .fill(Color.VCLightGray2)
                        .frame(height: 1)

                    HStack(alignment: .top) {
                        Text(talent.number)
                            .foregroundStyle(Color.VCLightGray)
                            .frame(width: 30, alignment: .leading)
                        Text(talent.description)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .font(Font.VCSmall)
                    .frame(maxWidth: .infinity, maxHeight: 40, alignment: .leading)
                }

                Rectangle()
                    .fill(Color.VCLightGray2)
                    .frame(height: 1)
            }
            .frame(maxWidth: .infinity)
        }
        .padding()
        .padding(.top, 30)
    }

    // MARK: - Collection
    private var collectionSection: some View {
        VStack(alignment: .leading) {
            VStack(alignment: .leading) {
                SectionHeader(number: "03", title: "COLLECTION")

                Text("분야별 디자인")
                    .fontWeight(.bold)
                    .lineHeight(.exact(points: 24 * 1.5))
                    .font(Font.VCExtraLarge)
                    .padding(.bottom, 0)
            }
            .padding(.horizontal)

            ScrollView(.horizontal) {
                HStack(spacing: 8) {
                    ForEach(Category.allCases, id: \.self) { category in
                        ButtonComponent(
                            buttonStyle: self.selectedCategory == category ? .primary : .secondary,
                            maxWidth: 300,
                            minHeight: 44,
                            maxHeight: 44,
                            labelTitle: category.title,
                            labelImage: nil
                        ) {
                            self.selectedCategory = category
                        }
                    }
                }
                .padding(.vertical, 1)
                .padding(.horizontal)
            }
            .scrollIndicators(.hidden)
            .frame(maxWidth: .infinity)

            VStack(alignment: .leading) {
                Divider()
                    .padding(.vertical, 10)

                Text(Category.setDescription(for: self.selectedCategory))
                    .font(Font.VCSmall)
                    .lineHeight(.exact(points: 14 * 1.6))
            }
            .padding(.horizontal)
        }
        .padding(.top, 40)
    }

    // MARK: - Career
    private var careerSection: some View {
        VStack(alignment: .leading) {
            SectionHeader(number: "04", title: "CAREER")

            Text("졸업 후 진로")
                .fontWeight(.bold)
                .lineHeight(.exact(points: 24 * 1.5))
                .font(Font.VCExtraLarge)
                .padding(.bottom, 3)

            Text("시각디자인을 전공하면 어떤 디자이너가 될 수 있을까요?")
                .font(Font.VCSmall)
                .padding(.bottom, 5)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 8) {
                ForEach(careers, id: \.title) { career in
                    CareerCard(item: career)
                }
            }
        }
        .padding()
        .padding(.top, 40)
    }

    // MARK: - Companies
    private var companiesSection: some View {
        TagSection(title: "취업업체", items: companies)
    }

    // MARK: - Certificates
    private var certificatesSection: some View {
        TagSection(title: "취득가능 자격증", items: certificates)
    }
}

// MARK: - Data Models
struct FeatureItem: Identifiable {
    let number: String
    let title: String
    let description: String
    var id: String { number }
}

struct CareerItem: Identifiable {
    let icon: String
    let title: String
    let subtitle: String
    var id: String { title }
}

struct TalentItem: Identifiable {
    let number: String
    let description: String
    var id: String { number }
}

// MARK: - Reusable Components
struct SectionHeader: View {
    let number: String
    let title: String

    var body: some View {
        Text("\(number) / \(title)")
            .font(Font.VCSmall)
            .foregroundStyle(Color.VCLightGray)
            .tracking(1.5)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 2)
    }
}

struct Badge: View {
    let text: String

    var body: some View {
        Text(text)
            .padding(EdgeInsets(top: 10, leading: 15, bottom: 10, trailing: 15))
            .background {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.VCLightGray2)
            }
    }
}

struct FeatureCard: View {
    let item: FeatureItem

    var body: some View {
        VStack(alignment: .leading) {
            Text(item.number)
                .foregroundStyle(Color.VCLightGray)
                .font(Font.VCSmall)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 2)

            Text(item.title)
                .font(Font.VCMedium)
                .fontWeight(.bold)
                .padding(.bottom, 5)

            Text(item.description)
                .font(Font.VCSmall)
                .lineHeight(.exact(points: 14 * 1.5))
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.VCLightGray2)
        }
    }
}

struct CareerCard: View {
    let item: CareerItem

    var body: some View {
        VStack(alignment: .leading) {
            Image(systemName: item.icon).resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)

            Text(item.title)
                .font(Font.VCSmall)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 10)

            Text(item.subtitle)
                .font(Font.VCSmall)
                .foregroundStyle(Color.VCLightGray)
                .frame(maxWidth: .infinity, alignment: .leading)
                .offset(y: 4)
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.VCLightGray2)
        }
    }
}

struct TagSection: View {
    let title: String
    let items: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(Font.VCMedium)
                .fontWeight(.bold)
                .padding(.bottom, 5)

            WrapLayout(spacing: 8) {
                ForEach(items, id: \.self) { item in
                    Text(item)
                        .padding(.horizontal, 15)
                        .padding(.vertical, 10)
                        .background {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.VCLightGray2)
                        }
                        .padding(.bottom, 10)
                }
            }
            .font(Font.VCSmall)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.top, 15)
        .padding()
    }
}

// MARK: - Wrap Layout
struct WrapLayout: Layout {
    let spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        var size = CGSize.zero
        var rowHeight: CGFloat = 0
        var rowWidth: CGFloat = 0

        for subview in subviews {
            let subsize = subview.sizeThatFits(.infinity)
            if rowWidth > 0 && rowWidth + spacing + subsize.width > proposal.width ?? .infinity {
                size.height += rowHeight
                size.width = max(size.width, rowWidth)
                rowHeight = 0
                rowWidth = 0
            }
            rowWidth = rowWidth > 0 ? rowWidth + spacing + subsize.width : subsize.width
            rowHeight = max(rowHeight, subsize.height)
        }

        size.width = max(size.width, rowWidth)
        size.height += rowHeight
        return size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var origin = bounds.origin
        var rowWidth: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let subsize = subview.sizeThatFits(.infinity)
            if rowWidth > 0 && rowWidth + spacing + subsize.width > bounds.width {
                origin.x = bounds.origin.x
                origin.y += rowHeight
                rowWidth = 0
                rowHeight = 0
            }

            subview.place(at: CGPoint(x: origin.x, y: origin.y), anchor: .topLeading, proposal: .infinity)
            origin.x += subsize.width + spacing
            rowWidth = rowWidth > 0 ? rowWidth + spacing + subsize.width : subsize.width
            rowHeight = max(rowHeight, subsize.height)
        }
    }
}

// MARK: - Category Enum
enum Category: CaseIterable {
    case branding
    case editorial
    case package
    case ui
    case motion
    case threedimension
    case advertising

    var title: String {
        switch self {
        case .branding: return "브랜드 디자인"
        case .editorial: return "편집디자인"
        case .package: return "패키지 디자인"
        case .ui: return "UI 디자인"
        case .motion: return "모션그래픽 디자인"
        case .threedimension: return "3D 그래픽 디자인"
        case .advertising: return "광고 디자인"
        }
    }

    static func setDescription(for category: Category) -> String {
        switch category {
        case .branding:
            return "브랜드 경험(BX, Brand Experience) 디자인은 단순히 눈에 보이는 로고나 심볼을 만드는 것을 넘어, 소비자가 브랜드를 접하는 모든 접점에서 일관된 메시지를 전달하도록 설계하는 전략적 디자인입니다. 시각적 언어를 바탕으로 브랜드의 철학과 가치를 체계적인 시스템으로 구축하며, 사용자의 감각과 인지, 행동에 영향을 미치는 총체적인 디자인 솔루션을 연구합니다."
        case .editorial:
            return "편집디자인은 텍스트와 이미지가 결합된 정보를 목적에 맞게 구조화하고, 이를 효과적으로 전달하기 위한 시각적 질서를 설계하는 과정입니다. 타이포그래피(Typography), 그리드 시스템, 레이아웃에 대한 깊은 이해를 바탕으로 정보의 우선순위를 결정하며, 독자가 콘텐츠를 직관적이고 몰입감 있게 소비할 수 있도록 최적화된 시각적 환경을 구축합니다. 인쇄 매체부터 디지털 인터랙티브 환경에 이르기까지, 메시지의 전달력을 극대화하는 체계적인 시각 언어를 연구합니다."
        case .package:
            return "패키지 디자인은 제품의 보호와 보관이라는 기능적 목적을 넘어, 제품의 정체성을 입체 공간으로 확장하여 전달하는 디자인입니다. 그래픽, 재질, 구조에 대한 통합적 접근을 통해 브랜드의 메시지를 입체적인 형태로 구현하며, 사용자의 촉각적 경험과 제품의 심미적 가치를 극대화하는 최적의 솔루션을 설계합니다. 제품이 소비자에게 전달되는 최종 접점에서 브랜드의 이미지를 각인시키는 시각적·물리적 커뮤니케이션 시스템을 연구합니다."
        case .ui:
            return "UI 디자인은 사용자가 디지털 제품과 상호작용하는 인터페이스를 시각적, 기능적으로 설계하는 과정입니다. 레이아웃, 타이포그래피, 컬러, 아이콘 등 시각적 요소를 체계적으로 관리하는 디자인 시스템을 구축하며, 사용자가 복잡한 정보를 직관적으로 인지하고 효율적으로 조작할 수 있도록 최적화된 인터랙션과 시각적 위계를 설계합니다. 사용자의 행동 패턴을 고려한 논리적이고 심미적인 인터페이스를 통해 제품의 사용성을 극대화하는 시각적 커뮤니케이션을 연구합니다."
        case .motion:
            return "모션그래픽 디자인은 정적인 그래픽 요소에 시간과 움직임의 원리를 결합하여 메시지를 전달하는 동적 시각 커뮤니케이션 과정입니다. 타이포그래피, 일러스트레이션, 영상, 사운드 등 다양한 매체를 결합하여 서사를 구축하며, 움직임의 물리적 법칙과 리듬을 활용해 시각적 몰입감을 극대화하는 연출 기법을 연구합니다."
        case .threedimension:
            return "3D 디자인은 평면적인 2D 그래픽을 넘어, 가상 공간 내에서 객체의 부피, 질감, 조명, 물리적 반응을 시뮬레이션하여 입체적인 결과물을 생성하는 과정입니다. 모델링, 텍스처링, 라이팅, 렌더링으로 이어지는 파이프라인을 통해 실재감 있는 시각적 객체를 구축하며, 공간과 사물에 대한 물리적 이해를 바탕으로 몰입감 있는 시각적 환경과 콘텐츠를 설계합니다."
        case .advertising:
            return "광고 디자인은 제품이나 서비스, 브랜드의 가치를 시각적으로 전달하여 소비자의 주목과 구매를 이끄는 커뮤니케이션 활동입니다. 이미지, 타이포그래피, 컬러, 레이아웃을 전략적으로 조합해 메시지 명확성과 시각적 임팩트를 동시에 추구하고, 브랜드 아이덴티티와 일관성을 유지합니다. 배너, 포스터, 옥외 광고, 디지털 광고 등 다양한 매체에 적용되며, 타겟 고객의 심리와 시장 환경을 분석해 설득력 있는 디자인을 생산하는 것이 핵심인 분야입니다."
        }
    }
}

// MARK: - Preview
#Preview {
    DivisionIntroView()
}
