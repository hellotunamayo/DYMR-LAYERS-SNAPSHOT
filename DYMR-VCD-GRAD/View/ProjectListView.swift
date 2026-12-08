//
//  ProjectListView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/2/26.
//

import SwiftUI

struct ProjectListView: View {
    let projectList: Project = .init()
    
    var artworkList: [Artwork] {
        return self.projectList.artworkList
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                ForEach (artworkList) { artwork in
                    NavigationLink {
                        ProjectDetailView(artworkData: artwork)
                    } label: {
                        VStack {
                            Image("artworks/\(artwork.imageNames[0])")
                                    .resizable()
                                    .frame(maxWidth: .infinity)
                                    .aspectRatio(contentMode: .fit)
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                                
                            HStack {
                                Text("\(artwork.title)")
                                    .fontWeight(.bold)
                                    .font(Font.VCSmall)
                                Spacer()
                                Text("\(artwork.artist.name)")
                                    .font(Font.VCSmall)
                            }
                            .foregroundStyle(Color.black)
                            .padding(.top, 1)
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

#Preview {
    ProjectListView()
}
