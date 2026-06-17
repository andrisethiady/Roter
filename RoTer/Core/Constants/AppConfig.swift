//
//  AppConfig.swift
//  RoTer
//
//  Created by Andri on 28/04/26.
//

import Foundation

enum AppConfig {
    static let baseURL: URL = {
        guard let urlString = Bundle.main.infoDictionary?["BASE_URL"] as? String,
              let url = URL(string: urlString) else {
            fatalError("BASE_URL tidak ditemukan di Info.plist")
        }
        return url
    }()
}
