//
//  City.swift
//  JSONDemo
//
//  Created by kai on 2026/2/10.
//

import Foundation
import SwiftUI

enum City: String, CaseIterable, Identifiable {
    case taipei = "臺北市"
    case newTaipei = "新北市"
    case taoyuan = "桃園市"
    case taichung = "臺中市"
    case tainan = "臺南市"
    case kaohsiung = "高雄市"
    case keelung = "基隆市"
    case hsinchuCity = "新竹市"
    case chiayiCity = "嘉義市"
    case hsinchuCounty = "新竹縣"
    case miaoli = "苗栗縣"
    case changhua = "彰化縣"
    case nantou = "南投縣"
    case yunlin = "雲林縣"
    case chiayiCounty = "嘉義縣"
    case pingtung = "屏東縣"
    case yilan = "宜蘭縣"
    case hualien = "花蓮縣"
    case taitung = "臺東縣"
    case penghu = "澎湖縣"
    case kinmen = "金門縣"
    case lienchiang = "連江縣"

    var id: String { rawValue }
    
    var color: Color {
            switch self {
            case .taipei: return Color(red: 0.85, green: 0.55, blue: 0.60)      // 柔粉
            case .newTaipei: return Color(red: 0.95, green: 0.75, blue: 0.50)   // 柔橘
            case .taoyuan: return Color(red: 0.55, green: 0.75, blue: 0.95)     // 柔藍
            case .taichung: return Color(red: 0.65, green: 0.85, blue: 0.55)    // 柔綠
            case .tainan: return Color(red: 0.95, green: 0.85, blue: 0.55)      // 柔黃
            case .kaohsiung: return Color(red: 0.95, green: 0.60, blue: 0.65)   // 柔珊瑚
            case .keelung: return Color(red: 0.60, green: 0.75, blue: 0.85)     // 柔青藍
            case .hsinchuCity: return Color(red: 0.80, green: 0.70, blue: 0.85) // 柔紫
            case .chiayiCity: return Color(red: 0.85, green: 0.80, blue: 0.65)  // 柔米黃
            case .hsinchuCounty: return Color(red: 0.60, green: 0.85, blue: 0.70)// 柔薄荷綠
            case .miaoli: return Color(red: 0.85, green: 0.60, blue: 0.70)      // 柔玫瑰
            case .changhua: return Color(red: 0.95, green: 0.70, blue: 0.60)    // 柔珊瑚橘
            case .nantou: return Color(red: 0.70, green: 0.85, blue: 0.80)      // 柔青綠
            case .yunlin: return Color(red: 0.75, green: 0.65, blue: 0.95)      // 柔淡紫
            case .chiayiCounty: return Color(red: 0.85, green: 0.70, blue: 0.55) // 柔棕米
            case .pingtung: return Color(red: 0.95, green: 0.55, blue: 0.60)    // 柔粉紅
            case .yilan: return Color(red: 0.60, green: 0.85, blue: 0.95)       // 柔湖藍
            case .hualien: return Color(red: 0.70, green: 0.60, blue: 0.95)     // 柔淡紫藍
            case .taitung: return Color(red: 0.95, green: 0.80, blue: 0.75)     // 柔橘粉
            case .penghu: return Color(red: 0.60, green: 0.95, blue: 0.80)      // 柔薄荷
            case .kinmen: return Color(red: 0.85, green: 0.60, blue: 0.95)      // 柔薰衣草
            case .lienchiang: return Color(red: 0.95, green: 0.85, blue: 0.80)  // 柔奶茶
            }
        }
}

extension City {
    var aliases: [String] {
        switch self {
        case .taipei:
            return ["臺北市", "台北市"]
        case .newTaipei:
            return ["新北市"]
        case .taoyuan:
            return ["桃園市"]
        case .taichung:
            return ["臺中市", "台中市"]
        case .tainan:
            return ["臺南市", "台南市"]
        case .kaohsiung:
            return ["高雄市"]
        case .taitung:
            return ["臺東縣", "台東縣"]
        default:
            return [rawValue]
        }
    }
}
