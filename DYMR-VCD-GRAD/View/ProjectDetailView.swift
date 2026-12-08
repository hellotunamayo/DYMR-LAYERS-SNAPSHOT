//
//  ProjectDetailView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/14/26.
//

import SwiftUI

struct ProjectDetailView: View {
    let artworkData: Artwork
    
    // MARK: - State
    @State private var selectedImage: ImageItem?
    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            ScrollView {
                ArtworkImage(name: artworkData.imageNames[0])
                titleSection
                descriptionSection
                gallerySection
            }
            .padding()
            .fullScreenCover(item: $selectedImage) { image in
                ImageFullScreenView(title: artworkData.title, imageName: image.imageName)
                    .background(Color.black)
            }
        }
    }
    
    // MARK: - Sections
    /// 프로젝트명 + 정보 (작가 / 타입 / 작업년도)
    private var titleSection: some View {
        VStack {
            Text(artworkData.title)
                .font(Font.VCLarge)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 24)
                .padding(.bottom, 12)
            
            DetailGrid(rows: detailRows)
        }
    }
    
    /// 정보 column 데이터
    private var detailRows: [DetailRowItem] {
        [
            DetailRowItem(label: "작가", value: artworkData.artist.name),
            DetailRowItem(label: "프로젝트 타입", value: artworkData.artworkType),
            DetailRowItem(label: "작업년도", value: String(artworkData.year)),
        ]
    }
    
    /// 프로젝트 소개
    private var descriptionSection: some View {
        VStack(alignment: .leading) {
            Text("프로젝트 소개")
                .font(Font.VCSmall)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text(artworkData.description)
                .padding(.top, 9)
                .font(Font.VCSmall)
                .lineHeight(.exact(points: 14 * 1.4))
        }
        .padding(EdgeInsets(top: 32, leading: 0, bottom: 0, trailing: 0))
    }
    
    /// 이미지 갤러리
    private var gallerySection: some View {
        VStack {
            ForEach(artworkData.imageNames, id: \.self) { imageName in
                ArtworkImage(name: imageName)
                    .onTapGesture {
                        selectedImage = ImageItem(imageName: imageName)
                    }
            }
        }
        .padding(.top, 40)
    }
}

// MARK: - Artwork Image
private struct ArtworkImage: View {
    let name: String
    
    var body: some View {
        Image("artworks/\(name)")
            .resizable()
            .frame(maxWidth: .infinity)
            .aspectRatio(contentMode: .fit)
    }
}

// MARK: - Detail Grid
private struct DetailRowItem: Identifiable {
    let label: String
    let value: String
    var id: String { label }
}

private struct DetailGrid: View {
    let rows: [DetailRowItem]
    
    var body: some View {
        Grid(horizontalSpacing: 0) {
            ForEach(rows) { row in
                DetailRow(label: row.label, value: row.value)
            }
            Rectangle()
                .fill(.black)
                .frame(height: 1)
                .offset(y: -3)
        }
    }
}

private struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        GridRow(alignment: .center) {
            Text(label)
                .font(Font.VCSmall)
                .fontWeight(.bold)
            Text(value)
                .font(Font.VCSmall)
        }
        .frame(maxWidth: .infinity, maxHeight: 40, alignment: .leading)
        .padding(EdgeInsets(top: 10, leading: 0, bottom: 5, trailing: 0))
        .overlay(alignment: .top) {
            Rectangle()
                .fill(.black)
                .frame(height: 1)
        }
    }
}

// MARK: - Image Full Screen
private struct ImageFullScreenView: View {
    let title: String
    let imageName: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack {
            HStack {
                ButtonComponent(isInverted: true, buttonStyle: .secondary, maxWidth: 100, minHeight: 44, maxHeight: 44, labelTitle: "닫기", labelImage: "xmark") {
                    dismiss()
                }
                
                Spacer()
            }
            .padding()
            
            ZoomableImageView(imageName: "artworks/\(imageName)")
        }
        .navigationTitle(title)
    }
}

// MARK: - Zoomable Image (UIScrollView wrapper)
private struct ZoomableImageView: UIViewRepresentable {
    typealias UIViewType = UIScrollView
    let imageName: String
    
    func makeUIView(context: Context) -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.delegate = context.coordinator
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.minimumZoomScale = 0.5
        scrollView.maximumZoomScale = 1.5
        scrollView.zoomScale = 0.5
        
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(named: imageName)
        
        scrollView.addSubview(imageView)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor)
        ])
        
        return scrollView
    }
    
    func updateUIView(_ uiView: UIScrollView, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator: NSObject, UIScrollViewDelegate {
        func viewForZooming(in scrollView: UIScrollView) -> UIView? {
            return scrollView.subviews.first { $0 is UIImageView } as? UIImageView
        }
    }
}

// MARK: - Models
private struct ImageItem: Identifiable {
    let imageName: String
    var id: String { imageName }
}

#Preview {
    ProjectDetailView(artworkData: Project().artworkList[2])
}
