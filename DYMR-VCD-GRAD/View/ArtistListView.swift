//
//  CardView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 10/2/26.
//

import SwiftUI

struct ArtistListView: View {
    enum TabType {
        case artist
        case artwork
    }
    
    let artistData = ArtistList.shared.artistList
    
    @State private var currentActivateIndex: Int? = nil
    @State private var expandedIndex: Int? = nil
    @State private var selectedTab: TabType = .artist
    
    var body: some View {
        NavigationStack {
            HStack {
                ButtonComponent(buttonStyle: selectedTab == .artist ? .primary : .secondary, maxWidth: 113, minHeight: 48, maxHeight: 48, labelTitle: "디자이너", labelImage: nil) {
                    selectedTab = .artist
                }
                
                ButtonComponent(buttonStyle: selectedTab == .artwork ? .primary : .secondary, maxWidth: 113, minHeight: 48, maxHeight: 48, labelTitle: "프로젝트", labelImage: nil) {
                    selectedTab = .artwork
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(EdgeInsets(top: 15, leading: 15, bottom: 12, trailing: 20))
            
            if selectedTab == .artist {
                ArtistListSubview(artistData: artistData).padding(.bottom)
            } else {
                ProjectListView().padding(.bottom)
            }
        }
    }
}

struct ArtistLableView: View {
    let artist: ArtistData
    
    var body: some View {
        GeometryReader { geometry in
            HStack {
                VStack(alignment: .leading) {
                    HStack(alignment: .bottom) {
                        Text("\(artist.name)")
                            .font(Font.VCExtraLarge)
                            .fontWeight(.bold)
                            .foregroundStyle(.black)
                        Text("\(artist.englishName)")
                            .foregroundStyle(Color.VCLightGray)
                    }
                    .padding(.bottom, 5)
                    
                    Text("\(artist.introductionText)")
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineSpacing(5)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                        .foregroundStyle(.black)
                }
                .padding()
                
                Spacer()
                
                Image("artists/\(artist.imageName)")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxHeight: geometry.size.height)
                    .padding(.top, 10)
                    .offset(x: -10)
            }
        }
    }
}

#Preview {
    ArtistListView()
}
