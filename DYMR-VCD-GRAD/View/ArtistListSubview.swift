//
//  ArtistList.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/2/26.
//

import SwiftUI

struct ArtistListSubview: View {
    let artistData: [ArtistData]
    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                ForEach(artistData.enumerated(), id: \.element.id) { index, data in
                    VStack(alignment:.leading, spacing: 10) {
                        NavigationLink {
                            ArtistProfileView(artistData: data)
                                .navigationTitle(Text("\(artistData[index].name)  디자이너"))
                        } label: {
                            ArtistLableView(artist: artistData[index])
                        }
                        .frame(height: geometry.size.height / 5.5, alignment: .leading)
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 5)
                    
                    if index != artistData.count - 1 {
                        Divider()
                            .background(.black)
                            .padding(.horizontal, 20)
                    }
                    
                }
            }
        }
    }
}

#Preview {
    ArtistListSubview(artistData: [])
}
