//
//  ImageURLBuilder.swift
//  resonance
//

import Foundation

enum ImageURLBuilder {
    static func picsum(seed: String, width: Int, height: Int) -> URL {
        let safe = seed.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? seed
        return URL(string: "https://picsum.photos/seed/\(safe)/\(width)/\(height)")!
    }
}
