//
//  GuestbookElementFallingViewModel.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 11/9/26.
//

import Foundation
import CoreMotion

@Observable
@MainActor
class GuestbookElementFallingViewModel {
    var selectedIndex: SelectedIndex? = nil
    
    // MARK: - Motion / Shake Detection
    private let motionManager = CMMotionManager()
    private let shakeThreshold: Double = 1.5
    private var previousMagnitude: Double = 0.0  // shake debounce용
    
    // shake 감지 시 Scene에서 호출할 클로저 (가속도 값 전달)
    var onShake: ((ShakeEvent) -> Void)?
    
    // tilt 감지 시 Scene에서 호출할 클로저 (중력 방향 변경)
    var onTilt: ((TiltEvent) -> Void)?
    
    func startMotionDetection() {
        guard motionManager.isDeviceMotionAvailable else {
            print("❌ Device motion is NOT available")
            return
        }
        
        print("✅ Device motion is available, starting shake + tilt detection")
        motionManager.deviceMotionUpdateInterval = 1.0 / 60.0
        
        motionManager.startDeviceMotionUpdates(to: .main) { [weak self] motion, error in
            guard let self = self else { return }
            
            if let error = error {
                print("❌ Motion error: \(error.localizedDescription)")
                return
            }
            
            guard let motion = motion else { return }
            
            // =======================
            // 1. Shake Detection (userAcceleration)
            // =======================
            let acc = motion.userAcceleration
            let magnitude = sqrt(
                acc.x * acc.x +
                acc.y * acc.y +
                acc.z * acc.z
            )
            
            // debounce: 직전 magnitude와 비슷한값이면 skip
            if abs(magnitude - self.previousMagnitude) < 0.5 && magnitude > self.shakeThreshold {
                self.previousMagnitude = magnitude
                return
            }
            
            if magnitude > self.shakeThreshold {
                self.previousMagnitude = magnitude
                
                #if DEBUG
                print("📊 [UserAccel] X: \(String(format: "%.2f", acc.x)), Y: \(String(format: "%.2f", acc.y)), Z: \(String(format: "%.2f", acc.z)) | Magnitude: \(String(format: "%.2f", magnitude))")
                #endif
                
                // 2D 화면 좌표로 매핑
                let screenX = -acc.x + acc.y  // 좌우 + 앞뒤
                let screenY = acc.z           // 상하
                
                let shakeEvent = ShakeEvent(x: screenX, y: screenY, magnitude: magnitude)
                self.onShake?(shakeEvent)
            }
            
            // =======================
            // 2. Tilt Detection (attitude) — device 기울기에 따른 중력 방향
            // =======================
            let attitude = motion.attitude
            
            // roll: 좌우 기울기 → gravity.x
            // pitch: 앞뒤 기울기 → gravity.y
            // gravity 방향: device가 기울어지면 그 반대 방향으로 중력 적용
            //   - device tilt right (roll > 0) → gravity.x < 0 (왼쪽으로 Falling)
            let gravityX = sin(attitude.roll) * 9.8
            let gravityY = -sin(attitude.pitch) * 9.8
            
            #if DEBUG
            print("🔄 [Tilt] Roll: \(String(format: "%.2f", attitude.roll)), Pitch: \(String(format: "%.2f", attitude.pitch))")
            print("   → Gravity: X=\(String(format: "%.2f", gravityX)), Y=\(String(format: "%.2f", gravityY))")
            #endif
            
            let tiltEvent = TiltEvent(gravityX: gravityX, gravityY: gravityY)
            self.onTilt?(tiltEvent)
        }
    }
    
    func stopMotionDetection() {
        motionManager.stopDeviceMotionUpdates()
    }
}

/// Shake 이벤트 - 가속도 값을 2D 화면 좌표로 매핑
struct ShakeEvent {
    let x: Double      // X축 가속도 (좌우, 앞뒤 합산)
    let y: Double      // Y축 가속도 (상하)
    let magnitude: Double  // 전체 크기
}

/// Tilt 이벤트 - device 기울기에 따른 중력 방향
struct TiltEvent {
    let gravityX: Double  // X축 중력 (좌우)
    let gravityY: Double  // Y축 중력 (상하)
}

struct SelectedIndex: Identifiable, Hashable {
    let id: Int
    let stickerName: String
}
