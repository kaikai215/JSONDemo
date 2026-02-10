//
//  CityListView.swift
//  JSONDemo
//
//  Created by kai on 2026/2/10.
//
//

import SwiftUI

struct CityListView: View {
    @StateObject private var viewModel = EventsViewModel()

    var body: some View {
        NavigationStack {
            LoadingView(isShowing: $viewModel.isLoading) {
                ScrollView {
                    cityGridView()
                        .padding()
                }
            }
            .alert(item: $viewModel.alertItem) { item in
                Alert(
                    title: Text(item.title),
                    message: Text(item.message),
                    dismissButton: .default(Text("確定")) {
                        viewModel.clearAlert()
                    }
                )
            }
            .navigationTitle("選擇縣市")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                viewModel.loadEvents()
            }
        }
    }
}

extension CityListView {
    private var columns: [GridItem] {
        [
            GridItem(.flexible()),
            GridItem(.flexible()),
            GridItem(.flexible())
        ]
    }

    @ViewBuilder
    private func cityGridView() -> some View {
        if viewModel.events.isEmpty, !viewModel.isLoading {
            emptyStateView()
        } else {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(City.allCases) { city in
                    NavigationLink(destination: EventListView(city: city, events: viewModel.events)) {
                        cityCardView(city: city)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    @ViewBuilder
    private func emptyStateView() -> some View {
        VStack(spacing: 12) {
            Image(systemName: "tray")
                .font(.largeTitle)
                .foregroundStyle(.secondary)
            Text("目前沒有展覽資料")
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 48)
    }

    @ViewBuilder
    private func cityCardView(city: City) -> some View {
        VStack(spacing: 6) {
            Text(city.rawValue)
                .font(.headline)
                .foregroundColor(.white)

            Text("\(viewModel.events.filter { $0.belongs(to: city) }.count) 展覽")
                .font(.caption)
                .foregroundColor(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, minHeight: 100)
        .background(
            LinearGradient(
                colors: [city.color.opacity(0.7), city.color],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(16)
        .shadow(color: .gray.opacity(0.4), radius: 4, x: 0, y: 4)
        .contentShape(Rectangle())
    }
}

#Preview() {
    CityListView()
}
