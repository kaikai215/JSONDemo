//
//  EventListView.swift
//  JSONDemo
//
//  Created by kai on 2026/2/10.
//
//

import SwiftUI

struct EventListView: View {
    let city: City
    let events: [CulturalEvent]

    private var filteredEvents: [CulturalEvent] {
        events.filter { $0.belongs(to: city) }
    }

    var body: some View {
        listContent()
            .navigationTitle(city.rawValue)
            .navigationBarTitleDisplayMode(.inline)
            .listStyle(.insetGrouped)
    }
}

extension EventListView {
    @ViewBuilder
    private func listContent() -> some View {
        if filteredEvents.isEmpty {
            emptyStateView()
        } else {
            List {
                ForEach(filteredEvents, id: \.uid) { item in
                    NavigationLink(destination: EventDetailView(event: item)) {
                        eventRow(item: item)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    @ViewBuilder
    private func emptyStateView() -> some View {
        List {
            Section {
                Text("此縣市目前沒有展覽")
                    .foregroundStyle(.secondary)
                    .italic()
                    .frame(maxWidth: .infinity)
                    .padding()
            }
        }
    }

    @ViewBuilder
    private func eventRow(item: CulturalEvent) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.title ?? "無標題")
                .font(.headline)

            if let info = item.showInfo?.first {
                Text(info.location ?? "")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(info.time ?? "")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview("即時資料 - 臺中市") {
    struct LivePreview: View {
        @StateObject private var vm = EventsViewModel()
        var body: some View {
            NavigationStack {
                EventListView(city: .taichung, events: vm.events)
                    .onAppear { vm.loadEvents() }
            }
        }
    }
    return LivePreview()
}
