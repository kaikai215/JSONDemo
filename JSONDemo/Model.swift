//
//  Model.swift
//  JSONDemo
//
//  Created by kai on 2026/2/10.
//

import Foundation

// MARK: - CulturalEvent
struct CulturalEvent: Codable {
    let version: String?
    let uid: String?
    let title: String?
    let category: String?
    let showInfo: [ShowInfo]?
    let showUnit: String?
    let discountInfo: String?
    let descriptionFilterHtml: String?
    let imageUrl: String?
    let masterUnit: [String]?
    let subUnit: [String]?
    let supportUnit: [String]?
    let otherUnit: [String]?
    let webSales: String?
    let sourceWebPromote: String?
    let comment: String?
    let editModifyDate: String?
    let sourceWebName: String?
    let startDate: String?
    let endDate: String?
    let hitRate: Int?

    enum CodingKeys: String, CodingKey {
        case version, title, category, showInfo, showUnit, discountInfo
        case descriptionFilterHtml, imageUrl, masterUnit, subUnit, supportUnit
        case otherUnit, webSales, sourceWebPromote, comment, editModifyDate
        case sourceWebName, startDate, endDate, hitRate
        case uid = "UID" 
    }
}

// MARK: - ShowInfo
struct ShowInfo: Codable {
    let time: String?
    let location: String?
    let locationName: String?
    let onSales: String?
    let price: String?
    let latitude: String?
    let longitude: String?
    let endTime: String?
}

extension CulturalEvent {
    func belongs(to city: City) -> Bool {
        guard let location = showInfo?.first?.location else { return false }
        return city.aliases.contains(where: location.contains)
    }
}
