//
//  AppColors.swift
//  RoTer
//
//  Created by Andri on 20/06/26.
//

import UIKit

/// Kumpulan warna semantik untuk aplikasi RoTer.
/// Pastikan nama string di dalam UIColor(named:) sesuai dengan yang ada di Assets.xcassets.
struct AppColors {
    
    // MARK: - Core
    static let primary = UIColor(named: "PrimaryColor") ?? .systemBrown
    static let background = UIColor(named: "BackgroundColor") ?? .systemGroupedBackground
    static let surface = UIColor(named: "SurfaceColor") ?? .white
    static let redRoter = UIColor(named: "RedRoter") ?? .systemRed
    
    // MARK: - Text
    static let textPrimary = UIColor(named: "TextPrimary") ?? .black
    static let textSecondary = UIColor(named: "TextSecondary") ?? .darkGray
    static let textInverted = UIColor.white
    
    // MARK: - Semantic / Status
    static let infoBackground = UIColor(named: "InfoBackground") ?? .systemBlue.withAlphaComponent(0.1)
    static let infoText = UIColor(named: "InfoText") ?? .systemBlue
    
    static let ErrorBackground = UIColor(named: "CriticalBackground") ?? .systemRed.withAlphaComponent(0.1)
    static let ErrorText = UIColor(named: "CriticalText") ?? .systemRed
    
    static let warningText = UIColor(named: "WarningText") ?? .systemOrange
}
