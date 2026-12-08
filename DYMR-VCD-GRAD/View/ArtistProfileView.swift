//
//  ArtistProfileView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 10/25/26.
//

import SwiftUI
import WebKit

struct ArtistProfileView: View {
    @State private var urlItem: URLItem?
    let artistData: ArtistData
    let artworkData: Project = .init()
    
    private var filteredArtwork: [Artwork] {
        return self.artworkData.artworkList.filter { $0.artist.name == self.name }
    }
    private var name: String {
        return self.artistData.name
    }
    private var englishName: String {
        return self.artistData.englishName
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                ZStack {
                    Rectangle()
                        .fill(Color.VCLightGray2)
                    Image("artists/\(artistData.imageName)")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 300)
                }
                .frame(maxWidth: .infinity, maxHeight: 340)
                .clipped()
                
                VStack(alignment: .leading) {
                    HStack(alignment: .bottom, spacing: 8) {
                        Text("\(name)")
                            .font(Font.VCLarge)
                            .fontWeight(.bold)
                        
                        Text("\(englishName)")
                            .font(Font.VCMedium)
                            .fontWeight(.medium)
                            .foregroundStyle(Color.VCLightGray)
                    }
                    .padding(.vertical, 5)
                    
                    Text("\(artistData.introductionText)\n\(artistData.email)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(Font.VCMedium)
                        .lineSpacing(4)
                        .padding(.top, 1)
                }
                .padding(EdgeInsets(top: 24, leading: 20, bottom: 0, trailing: 20))
                
                //MARK: Section 1
                VStack(alignment: .leading) {
                    HStack(alignment: .bottom, spacing: 5) {
                        Text("\(artistData.flavorTextTitle)")
                            .font(Font.VCMedium)
                            .fontWeight(.bold)
                    }
                    .padding(EdgeInsets(top: 1, leading: 0, bottom: 10, trailing: 0))
                    
                    Text("\(artistData.flavorText)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(Font.VCMedium)
                        .lineSpacing(4.3)
                    
                    VStack(alignment: .leading) {
                        ScrollView(.horizontal) {
                            HStack(spacing: 10) {
                                ForEach(artistData.interest.enumerated(), id: \.offset) { index, data in
                                    Text("#\(data)")
                                        .padding()
                                        .overlay {
                                            RoundedRectangle(cornerRadius: 4)
                                                .fill(Color.clear)
                                                .stroke(Color.VCLightGray, lineWidth: 1)
                                                .frame(maxHeight: 40)
                                                .opacity(0.2)
                                        }
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(.top, 4)
                }
                .padding(EdgeInsets(top: 24, leading: 20, bottom: 0, trailing: 20))
                
                //MARK: Section 2
                VStack(alignment: .leading) {
                    Text("SNS")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(Font.VCSmall)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.VCLightGray)
                        .padding(.bottom, 0)
                    
                    ScrollView(.horizontal){
                        HStack {
                            ForEach(artistData.socialNetwork.enumerated(), id: \.offset) { index, sns in
                                if let snsKey = sns.keys.first,
                                   let urlString = sns.values.first,
                                   let url = URL(string: urlString) {
                                    Button {
                                        urlItem = URLItem(url: url)
                                    } label: {
                                        Text(snsKey)
                                            .foregroundStyle(.black)
                                            .underline()
                                            .padding(EdgeInsets(top: 10, leading: 15, bottom: 10, trailing: 15))
                                            .background {
                                                RoundedRectangle(cornerRadius: 4)
                                                    .fill(Color(red: 243/255, green: 243/255, blue: 243/255, opacity: 1))
                                            }
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(20)
                
                //MARK: Section 3
                VStack(alignment: .leading) {
                    Text("PORTFOLIO")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(Font.VCSmall)
                        .fontWeight(.medium)
                        .foregroundStyle(Color.VCLightGray)
                        .padding(.bottom, 0)
                    
                    ForEach(filteredArtwork) { artwork in
                        NavigationLink {
                            ProjectDetailView(artworkData: artwork)
                        } label: {
                            VStack {
                                Image("artworks/\(artwork.imageNames[0])")
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(maxWidth: .infinity)
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                                    .padding(.top, 10)
                                
                                HStack(alignment: .top) {
                                    Text("\(artwork.title)")
                                        .font(Font.VCSmall)
                                        .fontWeight(.bold)
                                        .padding(.bottom, 0.5)
                                    
                                    Spacer()
                                    
                                    Text("\(name)")
                                        .font(Font.VCSmall)
                                        .fontWeight(.medium)
                                }
                                .padding(.top, 1)
                                .padding(.bottom, 10)
                            }
                            .foregroundStyle(Color.black)
                        }
                    }
                }
                .padding(EdgeInsets(top: 24, leading: 20, bottom: 40, trailing: 20))
            }
            .padding(.top, 1)
            .fullScreenCover(item: $urlItem) { item in
                WebViewWrapper(webView: WebView(url: item.url))
            }
        }
    }
}

private struct WebViewWrapper: View {
    @Environment(\.dismiss) private var dismiss
    let webView: WebView
    
    var body: some View {
        VStack(alignment: .leading) {
            Button {
                dismiss()
            } label: {
                Label("웹 브라우저 닫기", systemImage: "xmark")
                    .font(Font.VCSmall)
                    .foregroundStyle(Color.white)
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                    .background {
                        Capsule()
                            .fill(.black)
                    }
            }
            .frame(alignment: .leading)
            .padding()
            
            webView
        }
    }
}

//MARK: - Identifiable URL Wrapper
private struct URLItem: Identifiable {
    let id = UUID()
    let url: URL
}

//MARK: - WKWebView Wrapper
struct WebView: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: configuration)
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        uiView.load(request)
    }
}

#Preview {
    ArtistProfileView(artistData: ArtistList.shared.artistList[2])
}
