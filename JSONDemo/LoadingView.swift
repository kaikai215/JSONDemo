//
//  LoadingView.swift
//  JSONDemo
//
//  Created by kai on 2026/2/10.
//


import SwiftUI

struct LoadingView<Content: View>: View {
    @Binding var isShowing: Bool
    @ViewBuilder let content: () -> Content

    var body: some View {
        ZStack {
            content()
            if isShowing {
                Color.black.opacity(0.35)
                    .ignoresSafeArea()
                ProgressView("載入中…")
                    .tint(.white)
                    .scaleEffect(1.1)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: isShowing)
    }
}
