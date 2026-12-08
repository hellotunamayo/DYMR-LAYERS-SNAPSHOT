//
//  GuestbookElementFallingView.swift
//  DYMR-VCD-GRAD
//
//  Created by 6-402-00 on 9/7/26.
//

import SwiftUI
import SpriteKit

// 1. 물리 엔진을 담당할 SpriteKit Scene
class FallingGuestbookScene: SKScene {
    
    var viewModel = GuestbookElementFallingViewModel()
    var guestbookEntry: [GuestbookEntry] = []
    
    override func didMove(to view: SKView) {
        // 중력이 아래로 작용하도록 설정
        self.physicsWorld.gravity = CGVector(dx: 0, dy: -9.8)
        
        // 화면 테두리에 물적인 바닥/벽 경계선 설정 (박스들이 갇혀서 쌓이게 됨)
        self.physicsBody = SKPhysicsBody(edgeLoopFrom: self.frame)
        
        self.backgroundColor = .clear
        view.allowsTransparency = true
    }
    
    // MARK: - Shake Force Application (ViewModel에서 ShakeEvent 전달받음)
    func applyShakeForce(shakeEvent: ShakeEvent) {
        print("🎯 Applying shake force: X=\(String(format: "%.2f", shakeEvent.x)), Y=\(String(format: "%.2f", shakeEvent.y)) | Nodes: \(children.count)")
        
        // 가속도 값을 물리 임펄스 스케일로 변환 (적정 값으로 조정)
        let impulseMultiplier: CGFloat = 8.0
        let impulseX = CGFloat(shakeEvent.x) * impulseMultiplier
        let impulseY = CGFloat(shakeEvent.y) * impulseMultiplier
        
        for child in self.children {
            // 임펄스 적용 (순간 힘)
            child.physicsBody?.applyImpulse(CGVector(dx: impulseX, dy: impulseY))
        }
    }

    // MARK: - Tilt Gravity Application (ViewModel에서 TiltEvent 전달받음)
    func applyTiltGravity(tiltEvent: TiltEvent) {
        // device 기울기에 따라 gravity 방향 변경
        self.physicsWorld.gravity = CGVector(dx: CGFloat(tiltEvent.gravityX), dy: CGFloat(tiltEvent.gravityY))
    }
    
    func startAutoSpawn() {
        guard !guestbookEntry.isEmpty else { return }
        
        // 최대 30개까지만 자름 (Trim to max 30)
        guestbookEntry = Array(guestbookEntry.prefix(30))
        
        guestbookEntry.reverse()

        let wait = SKAction.wait(forDuration: 0.03)
        let spawn = SKAction.run { [weak self] in
            guard let self, let entry = self.guestbookEntry.first else { return }
            
            self.spawnObject(name: entry.name ?? "No name", id: entry.id ?? 0)
            self.guestbookEntry.removeFirst() // FIFO 방식으로 하나씩 꺼냄
            
            // 더 이상 남은 entry가 없으면 액션 중단
            if self.guestbookEntry.isEmpty {
                self.removeAction(forKey: "spawnSequence")
            }
        }

        // sequence 실행—but count 대신 .repeatForever와 함께 조건부 종료 가능
        let sequence = SKAction.sequence([wait, spawn])
        
        // 1. count-based approach (권장)
        let repeatAction = SKAction.repeat(sequence, count: guestbookEntry.count)
        run(repeatAction, withKey: "spawnSequence")
    }
    
    func spawnObject(name: String, id: Int) {
        let boxWidth: CGFloat = 70
        let boxHeight: CGFloat = 70
        
        // 1. ShapeNode 생성
        let boxSize = CGSize(width: boxWidth, height: boxHeight)
        let shape = self.makeShape(boxSize: boxSize)
        let boxNode = SKShapeNode(path: shape.cgPath)
        
        // 2. 데이터 노드 지정
        let fontAttribute = UIFont.boldSystemFont(ofSize: 14).fontName
        let textNode: SKLabelNode = SKLabelNode(fontNamed: fontAttribute)
        textNode.text = name.count > 4 ? String(name.prefix(3)) + "..." : name
        textNode.fontSize = 14
        textNode.fontColor = .black
        textNode.numberOfLines = 1
        textNode.horizontalAlignmentMode = .center
        textNode.verticalAlignmentMode = .center
        textNode.position = CGPoint(x: 0, y: 0)
        
        // 3. 배경 이미지 노드 지정
        let stickerName: [String] = ["sticker1", "sticker2", "sticker3", "sticker4", "sticker5", "sticker6"]
        let randomizedSticker: String = stickerName.randomElement() ?? "sticker1"
        let imageNode: SKSpriteNode = .init(imageNamed: randomizedSticker)
        imageNode.size = CGSize(width: boxWidth, height: boxHeight)
        
        // 4. 노드 데이터 정의
        imageNode.userData = NSMutableDictionary()
        textNode.userData = NSMutableDictionary()
        imageNode.userData?.setValue(id, forKey: "indexValue")
        textNode.userData?.setValue(id, forKey: "indexValue")
        imageNode.userData?.setValue(randomizedSticker, forKey: "stickerName")
        textNode.userData?.setValue(randomizedSticker, forKey: "stickerName")
        
        // 2. 박스 컬러 지정
        boxNode.strokeColor = .clear
        
        // 3. 위치 설정 (중앙 정렬을 위해 X는 화면 정중앙, Y는 최상단)
        boxNode.position = CGPoint(x: self.size.width / 2, y: self.size.height - 20)
        
        // 4. 사각형 물리 바디 부여 (박스 크기보다 약간 크게)
        boxNode.physicsBody = SKPhysicsBody(polygonFrom: shape.cgPath)
        
        // 물성치 설정
        boxNode.physicsBody?.restitution = 0.2 // 박스이므로 너무 튀지 않게 낮춤
        boxNode.physicsBody?.friction = 1.0  // 서로 마찰이 생기게 높임
        boxNode.physicsBody?.allowsRotation = true // 떨어지면서 기울어지게 설정
        
        boxNode.addChild(imageNode)
        boxNode.addChild(textNode)
        self.addChild(boxNode)
    }
    
    func makeShape(boxSize: CGSize) -> UIBezierPath {
        
        // 1. 6각형을 담을 가로, 세로 반지름 계산
        let sizeFactor: CGFloat = 1 / 2.1
        let widthRadius = boxSize.width * sizeFactor
        let heightRadius = boxSize.height * sizeFactor

        let hexagonPath = UIBezierPath()

        // 2. 위아래가 평평한 정방향 6각형의 6개 꼭짓점 좌표 연결
        for i in 0..<6 {
            // 30도(pi/6)를 더해 위아래 평평한 모양으로 시작, 60도(pi/3)씩 회전
            let angle = (CGFloat(i) * CGFloat.pi / 3) + (CGFloat.pi / 6)
            
            let x = widthRadius * cos(angle)
            let y = heightRadius * sin(angle)
            
            if i == 0 {
                hexagonPath.move(to: CGPoint(x: x, y: y))
            } else {
                hexagonPath.addLine(to: CGPoint(x: x, y: y))
            }
        }
        hexagonPath.close()
        return hexagonPath
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        
        // 터치된 위치에 있는 노드를 찾습니다.
        let touchedNode = atPoint(location)
        
        guard let userdata = touchedNode.userData,
              let index = userdata["indexValue"] as? Int,
              let stickerName = userdata["stickerName"] as? String else {
            return
        }
        
        self.viewModel.selectedIndex = SelectedIndex(id: index, stickerName: stickerName)
        
        #if DEBUG
        print(viewModel.selectedIndex ?? 0)
        #endif
    }
}

// 2. SwiftUI 메인 뷰
struct GuestbookElementFallingView: View {
    @State private var scene: FallingGuestbookScene?
    @State private var isPresented: Bool = false
    @State private var isLoading: Bool = false
    
    let viewModel = GuestbookElementFallingViewModel()
    let artist: ArtistData
    
    var body: some View {
        VStack {
            GeometryReader { geometry in
                VStack {
                    if isLoading {
                        VStack(alignment: .center) {
                            Image(systemName: "ellipsis")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 40)
                                .symbolEffect(.bounce, isActive: isLoading)
                                .padding(.bottom, 10)
                                
                            Text("방명록을 불러오는 중입니다")
                        }
                        .foregroundStyle(Color.gray)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else if let scene = scene {
                        SpriteView(scene: scene, options: [.allowsTransparency])
                            .background(Color(uiColor: .systemBackground))
                    } else {
                        EmptyView()
                    }
                }
                .onAppear {
                    Task {
                        if scene == nil {
                            isLoading = true
                            await self.initScene()
                            isLoading = false
                        }
                        self.resetBox()
                    }
                }
                .fullScreenCover(isPresented: $isPresented) {
                    WriteGuestbookView(isPresented: $isPresented, artist: artist) {
                        Task {
                            isLoading = true
                            scene = nil
                            await self.initScene()
                            isLoading = false
                            self.resetBox()
                        }
                    }
                }
                .sheet(item: Bindable(viewModel).selectedIndex) { item in
                    GuestbookContentView(stickerName: item.stickerName, index: item.id)
                        .presentationDetents([.medium])
                        .presentationBackground(Color.white)
                }
            }
            
            VStack {
                ButtonComponent(buttonStyle: .primary, maxWidth: .infinity,
                                minHeight: 60, maxHeight: 60, labelTitle: "전시 종료로 방명록 열람만 가능합니다", labelImage: nil) {
//                    isPresented.toggle()
                }.disabled(true)
            }
            .padding()
        }
    }
    
    private func initScene() async {
        do {
            let newScene = FallingGuestbookScene()
            let guestbook = try await fetchGuestbookData(receiver: artist.name)
            newScene.guestbookEntry = guestbook
            newScene.scaleMode = .resizeFill
            newScene.viewModel = self.viewModel
            
            // ViewModel의 onShake를 Scene의 applyShakeForce에 연결
            viewModel.onShake = { [weak newScene] event in
                newScene?.applyShakeForce(shakeEvent: event)
            }
            
            // ViewModel의 onTilt를 Scene의 applyTiltGravity에 연결
            viewModel.onTilt = { [weak newScene] tiltEvent in
                newScene?.applyTiltGravity(tiltEvent: tiltEvent)
            }
            
            // 모션 감지 시작
            viewModel.startMotionDetection()
            
            self.scene = newScene
        } catch {
            print("fetch guestbook error")
        }
    }
    
    private func fetchGuestbookData(receiver: String) async throws -> [GuestbookEntry] {
        let apiService = APIService()
        let guestbookList = try? await apiService.fetchGuestbookList(receiver: receiver)
        return guestbookList ?? []
    }
    
    private func resetBox() {
        self.scene?.removeAllChildren()
        self.scene?.startAutoSpawn()
    }
}

#Preview {
    GuestbookElementFallingView(artist: ArtistList.shared.artistList[0])
}
