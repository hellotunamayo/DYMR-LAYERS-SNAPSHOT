//
//  ContentView.swift
//  DYMR-VCD-GRAD
//
//  Created by 6-402-00 on 9/7/26.
//

import SwiftUI
import SpriteKit

// 1. 물리 엔진을 담당할 SpriteKit Scene
class FallingBoxScene: SKScene {
    
    // motif color
    let motifColors: [UIColor] = [
        // 1. 맨 아래 (분홍 / 연살구 연한 그라디언트)
        UIColor(red: 247/255, green: 218/255, blue: 228/255, alpha: 1.0),
        UIColor(red: 236/255, green: 202/255, blue: 188/255, alpha: 1.0),
        
        // 2. 보라색 / 연보라 구간
        UIColor(red: 178/255, green: 153/255, blue: 204/255, alpha: 1.0),
        UIColor(red: 125/255, green: 104/255, blue: 162/255, alpha: 1.0),
        UIColor(red: 102/255, green: 88/255, blue: 139/255, alpha: 1.0),
        
        // 3. 하늘색 / 파란색 하단 그라디언트
        UIColor(red: 130/255, green: 165/255, blue: 210/255, alpha: 1.0),
        
        // 4. 노란색 / 주황색 얇은 띠 구간
        UIColor(red: 244/255, green: 182/255, blue: 78/255, alpha: 1.0),
        UIColor(red: 248/255, green: 220/255, blue: 71/255, alpha: 1.0),
        UIColor(red: 62/255, green: 76/255, blue: 74/255, alpha: 1.0), // 얇은 어두운 선
        
        // 5. 진한 파란색 / 짙은 딥블루 구간
        UIColor(red: 35/255, green: 77/255, blue: 162/255, alpha: 1.0),
        UIColor(red: 52/255, green: 105/255, blue: 198/255, alpha: 1.0),
        
        // 6. 코랄 / 산호빛 분홍 구간
        UIColor(red: 238/255, green: 128/255, blue: 128/255, alpha: 1.0),
        
        // 7. 초록색 / 에메랄드 그린 구간
        UIColor(red: 38/255, green: 161/255, blue: 108/255, alpha: 1.0),
        UIColor(red: 60/255, green: 185/255, blue: 132/255, alpha: 1.0),
        
        // 8. 밝은 아이보리 / 크림색 밴드
        UIColor(red: 235/255, green: 243/255, blue: 228/255, alpha: 1.0),
        
        // 9. 분홍색 / 핫핑크 / 로즈 밴드 구간
        UIColor(red: 228/255, green: 122/255, blue: 168/255, alpha: 1.0),
        UIColor(red: 218/255, green: 60/255, blue: 138/255, alpha: 1.0),
        UIColor(red: 230/255, green: 105/255, blue: 160/255, alpha: 1.0),
        UIColor(red: 238/255, green: 175/255, blue: 195/255, alpha: 1.0),
        
        // 10. 노란색 밴드
        UIColor(red: 246/255, green: 234/255, blue: 108/255, alpha: 1.0),
        
        // 11. 청록 / 맑은 연두색 얇은 선
        UIColor(red: 135/255, green: 205/255, blue: 170/255, alpha: 1.0),
        
        // 12. 맨 위 (연두색 / 라임 그린 구간)
        UIColor(red: 121/255, green: 190/255, blue: 83/255, alpha: 1.0),
        UIColor(red: 146/255, green: 206/255, blue: 98/255, alpha: 1.0)
    ]
    
    override func didMove(to view: SKView) {
        // 중력이 아래로 작용하도록 설정
        self.physicsWorld.gravity = CGVector(dx: 0, dy: -9.8)
        
        // 화면 테두리에 물리적인 바닥/벽 경계선 설정 (박스들이 갇혀서 쌓이게 됨)
        self.physicsBody = SKPhysicsBody(edgeLoopFrom: self.frame)
        
        self.backgroundColor = .clear
        view.allowsTransparency = true
        
    }
    
    func startAutoSpawn() {
        let repeatConstant: Int = 5
        var currentIndex: Int = 0
        var repeatCount: Int = 0
        
        let wait = SKAction.wait(forDuration: 0.03) // 박스 생성 딜레이
        let spawn = SKAction.run { [weak self] in
            guard let self else { return }
            
            if currentIndex < self.motifColors.count {
                self.spawnObject(colorIndex: currentIndex)
                repeatCount += 1
                
                if repeatCount >= repeatConstant {
                    repeatCount = 0
                    currentIndex += 1
                }
            }
        }
        let sequence = SKAction.sequence([wait, spawn])
        let repeatAction = SKAction.repeat(sequence, count: self.motifColors.count * repeatConstant)
        self.run(repeatAction)
    }
    
    func spawnObject(colorIndex: Int) {
        let boxWidth = self.size.width * 0.95
        let boxHeight: CGFloat = CGFloat.random(in: 5.0...9.0)
        
        // 1. 사각형 모양의 ShapeNode 생성
        let boxSize = CGSize(width: boxWidth, height: boxHeight)
        let boxNode = SKShapeNode(rectOf: boxSize, cornerRadius: 1) // 모서리를 살짝 부드럽게
        
        // 2. 박스 컬러 지정
        let randomColor = motifColors[colorIndex]
        boxNode.fillColor = randomColor
        boxNode.strokeColor = .clear // 테두리선은 없앰
        
        // 3. 위치 설정 (중앙 정렬을 위해 X는 화면 정중앙, Y는 최상단)
        boxNode.position = CGPoint(x: self.size.width / 2, y: self.size.height - 20)
        
        // 4. 사각형 물리 바디 부여 (박스 크기보다 약간 크게)
        boxNode.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: boxSize.width, height: boxSize.height + 1) )
        
        // 물성치 설정
        boxNode.physicsBody?.restitution = 0.0 // 박스이므로 너무 튀지 않게 낮춤
        boxNode.physicsBody?.friction = 1.0   // 서로 마찰이 생겨 잘 얹어지도록 높임
        boxNode.physicsBody?.allowsRotation = true // 떨어지면서 기울어지게 설정
        
        self.addChild(boxNode)
    }
}

// 2. SwiftUI 메인 뷰
struct WaruruView: View {
    @State private var scene: FallingBoxScene?
    
    var body: some View {
        GeometryReader { geometry in
            VStack {
                if let scene = scene {
                    SpriteView(scene: scene, options: [.allowsTransparency])
                        .background(Color(uiColor: .systemBackground))
                        .ignoresSafeArea()
                }
            }
            .onAppear {
                if scene == nil {
                    let newScene = FallingBoxScene(size: geometry.size)
                    newScene.scaleMode = .resizeFill
                    self.scene = newScene
                }
                
                self.resetBox()
            }
        }
    }
    
    private func resetBox() {
        self.scene?.removeAllChildren()
        self.scene?.startAutoSpawn()
    }
}

#Preview {
    WaruruView()
}
