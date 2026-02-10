//
//  ViewModel.swift
//  JSONDemo
//
//  Created by kai on 2026/2/10.
//
//

import Foundation
import SwiftUI
import Combine

// MARK: - EventsViewModel
@MainActor
final class EventsViewModel: RootViewModel {
    @Published var events: [CulturalEvent] = []

    private let service = Service()

}

extension EventsViewModel {
    func loadEvents() {
        showLoading(true)
        clearAlert()
        Task { [weak self] in
            guard let self else { return }
            do {
                let result = try await fetchEvents()
                events = result
            } catch {
                showAlert(title: "錯誤", message: "載入失敗 \(error)")
            }
            showLoading(false)
        }
    }
}

extension EventListView{ }

extension EventsViewModel {
    private func fetchEvents() async throws -> [CulturalEvent] {
        try await service.fetchEvents()
    }
}
