//
//  Service.swift
//  JSONDemo
//
//  Created by kai on 2026/2/10.
//

import Foundation

enum APIError: Error {
    case badStatus(Int)
}

final class Service {
    func fetchEvents() async throws -> [CulturalEvent] {
        let url = URL(string: "https://cloud.culture.tw/frontsite/trans/SearchShowAction.do?method=doFindTypeJ&category=6")!
        let (data, response) = try await URLSession.shared.data(from: url)
        
        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw APIError.badStatus(http.statusCode)
        }
        
        //解析Data -> [CulturalEvent]
        return try JSONDecoder().decode([CulturalEvent].self, from: data)
    }
}
