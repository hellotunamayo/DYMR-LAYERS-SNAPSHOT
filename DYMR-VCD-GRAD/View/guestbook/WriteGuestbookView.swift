//
//  WriteGuestbookView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 10/19/26.
//

import SwiftUI

@Observable
class NavigationRouter {
    var path = NavigationPath()
    
    func popToRoot() {
        self.path = NavigationPath()
    }
}

struct WriteGuestbookView: View {
    @FocusState private var isEditorFocused: Bool
    
    @State private var router: NavigationRouter = NavigationRouter()
    @State private var letterCount: Int = 0
    @State private var selectedArtist: ArtistData? = nil
    @State private var writerName: String = ""
    @State private var bodyText: String = ""
    @State private var isSending: Bool = false
    @State private var errorOccurred: Bool = false
    @State private var errorMessage: String = ""
    
    @Binding var isPresented: Bool

    let artist: ArtistData
    var action: () -> Void
    
    enum GuestbookError: LocalizedError {
        case nameFieldEmpty
        
        var errorDescription: String? {
            switch self {
                case .nameFieldEmpty: return "작성자 이름은 필수 입력 사항입니다."
            }
        }
    }
    
    var body: some View {
        NavigationStack(path: $router.path) {
            VStack {
                ScrollView {
                    VStack(alignment: .leading) {
                        Text("\(artist.name) 작가에게 응원의 한 겹을 남겨주세요!")
                            .foregroundStyle(Color.black)
                            .font(Font.VCMedium)
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .offset(x: 2)

                        Text("이름(필수)")
                            .foregroundStyle(Color.gray)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .offset(x: 2)
                            .padding(.top, 28)
                        
                        VStack {
                            TextField("이름을 입력해 주세요", text: $writerName)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 10)
                                .focused($isEditorFocused)
                        }
                        .overlay {
                            RoundedRectangle(cornerRadius: 4)
                                .stroke(Color.gray, lineWidth: 1)
                                .padding(1)
                                .opacity(0.3)
                                .frame(height: 40)
                        }
                        
                        Text("내용")
                            .foregroundStyle(Color.gray)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .offset(x: 2)
                            .padding(.top, 28)
                        
                        TextEditor(text: $bodyText)
                            .frame(height: 300)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4)
                                    .stroke(Color.gray, lineWidth: 1)
                                    .padding(1)
                                    .opacity(0.3)
                            }
                            .onChange(of: bodyText) { _, newValue in
                                let maxLength: Int = 200
                                if newValue.count > maxLength {
                                    bodyText = String(newValue.prefix(maxLength))
                                }
                            }
                            .focused($isEditorFocused)
                        
                        Text("\(bodyText.count) / 200")
                            .foregroundStyle(Color.gray)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    .frame(maxWidth: .infinity)
                }
                .toolbar {
                    ToolbarItemGroup(placement: .keyboard) {
                        Spacer() // 버튼을 우측으로 밀어줍니다.
                        
                        Button("완료") {
                            isEditorFocused = false // 키보드 내리기
                        }
                        .font(.body.bold())
                    }
                }
                
                if errorOccurred {
                    Text("\(errorMessage)")
                        .font(Font.VCSmall)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .frame(alignment: .center)
                }
                
                VStack {
                    ButtonComponent(buttonStyle: .primary, maxWidth: .infinity, minHeight: 60, maxHeight: 60, labelTitle: "Layers 남기기", labelImage: isSending ? "ellipsis" : nil ) {
                        Task {
                            withAnimation {
                                isSending = true
                            }
                            
                            do {
                                if writerName.isEmpty {
                                    self.errorOccurred = true
                                    throw GuestbookError.nameFieldEmpty
                                } else {
                                    await sendDataAndNavigate()
                                }
                                isSending = false
                            } catch {
                                self.errorMessage = error.localizedDescription
                                errorOccurred = true
                                isSending = false
                            }
                        }
                    }
                    .opacity(isSending ? 0.2 : 1)
                    .disabled(isSending ? true : false)
                    
                    ButtonComponent(buttonStyle: .secondary, maxWidth: .infinity, minHeight: 60, maxHeight: 60, labelTitle: "이전으로 돌아가기", labelImage: nil) {
                        self.isPresented = false
                    }
                }
            }
            .padding()
            .padding(.bottom, isEditorFocused ? 40 : 20)
        }
    }
    
    @MainActor
    private func sendDataAndNavigate() async {
        do {
            if try await sendData() {
                self.isPresented = false
                self.action()
            }
        } catch {
            print("(sendDataAndNavigate) error: \(error)")
        }
    }

    private func sendData() async throws -> Bool {
        let apiService = APIService()

        enum SendError: Error {
            case receiverNotFound
        }
        
        let receiverName = artist.name
        let name = self.$writerName
        let content = self.$bodyText
        let entry = GuestbookEntry(id: nil, receiver: receiverName, name: name.wrappedValue, content: content.wrappedValue, createdAt: nil)

        let _ = try await apiService.createGuestbookEntry(entry)
        
        return true
    }
}

#Preview {
    WriteGuestbookView(isPresented: .constant(false), artist: ArtistList.shared.artistList[0]) {
        print("hey!")
    }
}
