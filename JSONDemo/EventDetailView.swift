//
//  EventDetailView.swift
//  JSONDemo
//
//  點擊展覽列表後顯示的詳情：展覽名稱、票價、地點、簡介、地址、開始/結束時間
//

import SwiftUI

struct EventDetailView: View {
    let event: CulturalEvent

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                detailSection(title: "展覽名稱", content: event.title)
                detailSection(title: "簡介", content: event.descriptionFilterHtml?.strippingHTML ?? nil)
                detailSection(title: "票價", content: event.showInfo?.first?.price)
                detailSection(title: "地點", content: event.showUnit)
                detailSection(title: "地址", content: event.showInfo?.first?.location)
                detailSection(title: "開展日期", content: event.startDate)
                detailSection(title: "閉展時間", content: event.endDate)
            }
            .padding()
        }
        .navigationTitle(event.title ?? "展覽詳情")
        .navigationBarTitleDisplayMode(.inline)
    }
}

extension EventDetailView {
    @ViewBuilder
    private func detailSection(title: String, content: String?) -> some View {
        if let content, !content.isEmpty {
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(content)
                    .font(.body)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

// MARK: - HTML 轉純文字（簡介顯示用）
private extension String {
    var strippingHTML: String {
        replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
            .replacingOccurrences(of: "&nbsp;", with: " ")
            .replacingOccurrences(of: "&amp;", with: "&")
            .replacingOccurrences(of: "&lt;", with: "<")
            .replacingOccurrences(of: "&gt;", with: ">")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

#Preview {
    let event = CulturalEvent(
        version: "1",
        uid: "1",
        title: "測試展覽",
        category: "6",
        showInfo: [
            ShowInfo(
                time: "2026-02-10 10:00",
                location: "臺中市北區館前路一號",
                locationName: nil,
                onSales: nil,
                price: "免費",
                latitude: nil,
                longitude: nil,
                endTime: nil
            )
        ],
        showUnit: "臺中市文化局",
        discountInfo: nil,
        descriptionFilterHtml: "<p>這是簡介內容</p>",
        imageUrl: nil,
        masterUnit: nil,
        subUnit: nil,
        supportUnit: nil,
        otherUnit: nil,
        webSales: nil,
        sourceWebPromote: nil,
        comment: nil,
        editModifyDate: nil,
        sourceWebName: nil,
        startDate: "2026-02-01",
        endDate: "2026-02-28",
        hitRate: nil
    )
    return NavigationStack {
        EventDetailView(event: event)
    }
}
