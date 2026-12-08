//
//  ArtistGuestbookListView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/9/26.
//

import SwiftUI

struct ArtistGuestbookListView: View {
    let gridItems: [GridItem] = [
        GridItem(.adaptive(minimum: 120), spacing: nil, alignment: .center)
    ]
    let artistList: [ArtistData] = ArtistList.shared.artistList
    
    var body: some View {
        NavigationStack {
            ScrollView {
                Text("방명록")
                    .font(Font.VCLarge)
                    .fontWeight(.bold)
                    .padding(.top)
                LazyVGrid(columns: gridItems, spacing: 10) {
                    ForEach(Array(artistList.enumerated()), id: \.element.id) { index, artist in
                        NavigationLink {
                            GuestbookElementFallingView(artist: artist)
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color.VCLightGray2)
                                
                                VStack{
                                    Image("artists/\(artist.imageName)")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                    Text("\(artist.name) 디자이너")
                                        .font(Font.VCMedium)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.black)
                                }
                                .padding(.bottom)
                            }
                        }
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    ArtistGuestbookListView()
}
