//
//  ButtonComponent.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 10/6/26.
//

import SwiftUI

enum ButtonStyle {
    case primary
    case secondary
    case dimmed
}

struct ButtonComponent: View {
    @State var isInverted: Bool = false
    
    let buttonStyle: ButtonStyle
    let maxWidth: CGFloat
    let minHeight: CGFloat
    let maxHeight: CGFloat
    let labelTitle: String
    let labelImage: String?
    let action: () -> Void
    
    var body: some View {
        if buttonStyle == .primary {
            Button {
                action()
            } label: {
                if labelImage != nil {
                    Label(labelTitle, systemImage: labelImage ?? "questionmark")
                        .foregroundStyle(isInverted ? .black : .white)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    Text(labelTitle)
                        .foregroundStyle(isInverted ? .black : .white)
                        .padding(.horizontal, 20)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .background(Color.black)
            .frame(maxWidth: maxWidth, minHeight: minHeight, maxHeight: maxHeight)
            .clipShape(Capsule())
        } else if buttonStyle == .secondary {
            Button {
                action()
            } label: {
                if labelImage != nil {
                    Label(labelTitle, systemImage: labelImage ?? "questionmark")
                        .foregroundStyle(isInverted ? .white : .black)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    Text(labelTitle)
                        .foregroundStyle(isInverted ? .white : .black)
                        .padding(.horizontal, 20)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .frame(maxWidth: maxWidth, minHeight: minHeight, maxHeight: maxHeight)
            .clipShape(Capsule())
            .overlay {
                Capsule()
                    .stroke(isInverted ? .white : .black, style: StrokeStyle(lineWidth: 2))
            }
        } else {
            Button {
                action()
            } label: {
                if labelImage != nil {
                    Label(labelTitle, systemImage: labelImage ?? "questionmark")
                        .foregroundStyle(isInverted ? .white : .black)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    Text(labelTitle)
                        .foregroundStyle(isInverted ? .white : .black)
                        .padding(.horizontal, 20)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .background(Color.gray)
            .frame(maxWidth: maxWidth, minHeight: minHeight, maxHeight: maxHeight)
            .clipShape(Capsule())
        }
    }
    
    mutating func changeInverted(_ value : Bool) {
        self.isInverted = value
    }
}

#Preview {
    ButtonComponent(buttonStyle: .secondary, maxWidth: .infinity, minHeight: 60, maxHeight: 60, labelTitle: "Button", labelImage: "") {
        print("hello!")
    }
}
