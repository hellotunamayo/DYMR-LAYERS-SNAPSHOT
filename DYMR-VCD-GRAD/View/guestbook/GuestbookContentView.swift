//
//  GuestbookContentView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/9/26.
//

import SwiftUI

struct GuestbookContentView: View {
    @State private var isFetching: Bool = true
    @State private var name: String = ""
    @State private var content: String = ""
    @State private var createdAt: String = ""
    @State var stickerName: String
    
    let index: Int
    let apiService: APIService = .init()
    var convertedDate: String {
        let formatter = DateFormatter()
        let dateString = createdAt
        let isoFormatter = ISO8601DateFormatter()
        
        formatter.dateFormat = "yyyy.MM.dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        guard let date = isoFormatter.date(from: dateString) else {
            return "Unknown Date"
        }
        let convertedDateString = formatter.string(from: date)
        return convertedDateString
    }
    
    var body: some View {
        VStack {
            if isFetching {
                ProgressView()
            } else {
                ZStack {
                    Image(stickerName)
                        .resizable()
                        .frame(width: 110, height: 110)
                        .aspectRatio(contentMode: .fit)
                    
                    Text("\(name)")
                        .font(Font.VCMedium)
                        .fontWeight(.bold)
                }
                .padding(.top, 40)
                
                Rectangle()
                    .frame(width: 12, height: 1)
                    .backgroundStyle(Color.black)
                    .padding()
                    .padding(.top, 0)
                
                Text("\(content)")
                    .font(Font.VCMedium)
                    .fontWeight(.bold)
                    .lineSpacing(16 * 0.45)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 30)
                
                Spacer()
                
                Text("\(convertedDate)")
                    .font(Font.VCSmall)
                    .foregroundStyle(Color.gray)
                    .padding()
            }
        }
        .onAppear {
            Task {
                let entry = try? await apiService.fetchGuestbook(id: index)
                self.name = entry?.name ?? "No Name"
                self.content = entry?.content ?? "Empty Content"
                self.createdAt = entry?.createdAt ?? "No Date"
                self.isFetching = false
            }
        }
    }
}

#Preview {
    GuestbookContentView(stickerName: "sticker1", index: 1)
}
