//
//  Extension.swift
//  DYMR-VCD-GRAD
//
//  Created by Minyoung Yoo on 10/25/26.
//

import SwiftUI

extension Font {
    /// Font size: 12.0
    static var VCExtraSmall: Font {
        return Font.system(size: 12)
    }
    
    /// Font size: 14.0
    static var VCSmall: Font {
        return Font.system(size: 14)
    }
    
    /// Font size: 16.0
    static var VCMedium: Font {
        return Font.system(size: 16)
    }
    
    /// Font size: 24.0
    static var VCLarge: Font {
        return Font.system(size: 24)
    }
    
    /// Font size: 28.0
    static var VCExtraLarge: Font {
        return Font.system(size: 28)
    }
}

extension Color {
    static var VCLightGray: Color {
        return Color(red: 134/255, green: 134/255, blue: 134/255)
    }
    
    static var VCLightGray2: Color {
        return Color(red: 243/255, green: 243/255, blue: 243/255)
    }
}
