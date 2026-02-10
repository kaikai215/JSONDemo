//
//  RootViewModel.swift
//  JSONDemo
//
//  Created by kai on 2026/2/10.
//


import Foundation
import SwiftUI
import Combine

struct AlertItem: Identifiable {
    let id = UUID()
    let title: String
    let message: String
}
@MainActor
class RootViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var alertItem: AlertItem?

    func showLoading(_ showing: Bool) {
        isLoading = showing
    }

    func showAlert(title: String, message: String) {
        alertItem = AlertItem(title: title, message: message)
    }

    func clearAlert() {
        alertItem = nil
    }
}
