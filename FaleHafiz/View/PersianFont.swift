//
//  PersianFont.swift
//  FaleHafiz
//
//  Created by Naim Akbary on 2025-08-08.
//

import SwiftUI
import UIKit

// MARK: - Persian Font Configuration
struct PersianFontConfig {
    // Common PostScript names for Naskh fonts
    static let possibleNaskhNames = [
        "NaskhArabic",
        "DecoTypeNaskh", 
        "Naskh",
        "NaskhArabic-Regular",
        "DecoTypeNaskhRegular"
    ]
    
    // Determine the actual font name that works
    static let naskhFontName: String = {
        // Try each possible name
        for fontName in possibleNaskhNames {
            if UIFont(name: fontName, size: 16) != nil {
                print("✅ Found Persian font: \(fontName)")
                return fontName
            }
        }
        
        // If none found, print available fonts for debugging
        print("❌ No Persian font found. Available fonts:")
        printAvailableFonts()
        
        // Fallback to system font with better Persian support
        return ".AppleSystemUIFont"
    }()
    
    private static func printAvailableFonts() {
        for family in UIFont.familyNames.sorted() {
            print("Family: \(family)")
            for name in UIFont.fontNames(forFamilyName: family) {
                print("   \(name)")
            }
        }
    }
}

// MARK: - SwiftUI Extensions
extension View {
    /// Apply Persian Naskh font with proper size
    func naskhFont(size: CGFloat, weight: Font.Weight = .regular) -> some View {
        self.font(.custom(PersianFontConfig.naskhFontName, size: size))
    }
    
    /// Apply Persian text styling (font + RTL alignment)
    func persianText(size: CGFloat, weight: Font.Weight = .regular) -> some View {
        self
            .naskhFont(size: size, weight: weight)
            .multilineTextAlignment(.trailing)
            .lineSpacing(4) // Better line spacing for Persian text
    }
    
    /// Apply Persian title styling
    func persianTitle(size: CGFloat = 32) -> some View {
        self
            .naskhFont(size: size, weight: .bold)
            .multilineTextAlignment(.center)
            .lineSpacing(6)
    }
    
    /// Apply Persian body text styling
    func persianBody(size: CGFloat = 18) -> some View {
        self
            .naskhFont(size: size)
            .multilineTextAlignment(.center)
            .lineSpacing(8)
            .fixedSize(horizontal: false, vertical: true)
    }
}
