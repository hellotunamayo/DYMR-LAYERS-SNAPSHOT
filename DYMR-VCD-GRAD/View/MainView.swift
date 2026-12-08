//
//  MainView.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 9/29/26.
//

import SwiftUI

struct MainView: View {
    @State private var isLogoVisible: Bool = false
    @State private var isButtonsVisible: Bool = false
    @State private var navigationPath: NavigationPath = .init()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack {
                WaruruView()
                
                VStack {
                    //logo image
                    Image("logo-v")
                        .frame(height: 100)
                        .aspectRatio(contentMode: .fit)
                        .opacity(isLogoVisible ? 1.0 : 0)
                        .animation(Animation.easeInOut, value: isLogoVisible)
                        .onAppear {
                            Task {
                                try? await Task.sleep(nanoseconds: 300_000_000)
                                self.isLogoVisible = true
                            }
                        }
                        .onDisappear {
                            self.isLogoVisible = false
                        }
                    
                    HStack(spacing: 20) {
                        ButtonComponent(buttonStyle: .secondary, maxWidth: .infinity, minHeight: 48, maxHeight: 48.0, labelTitle: "전시소개", labelImage: nil) {
                            self.navigationPath.append("exhibition")
                        }
                        ButtonComponent(buttonStyle: .secondary, maxWidth: .infinity, minHeight: 48, maxHeight: 48.0, labelTitle: "학과소개", labelImage: nil) {
                            self.navigationPath.append("division")
                        }
                    }
                    .animation(Animation.easeInOut, value: isButtonsVisible)
                    .opacity(isButtonsVisible ? 1.0 : 0)
                    .padding(20)
                    .onAppear {
                        Task {
                            try? await Task.sleep(nanoseconds: 500_000_000)
                            self.isButtonsVisible = true
                        }
                    }
                    .onDisappear {
                        self.isButtonsVisible = false
                    }
                    
                    Spacer()
                }
                .padding()
                .navigationDestination(for: String.self) { path in
                    if path == "exhibition" {
                        ExhibitionIntroView()
                            .navigationTitle("전시소개")
                    } else {
                        DivisionIntroView()
                            .navigationTitle("학과소개")
                    }
                }
            }
        }
    }
}

#Preview {
    MainView()
}
