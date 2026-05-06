//
//  WebViewPage.swift
//  ReveChat_WebViewCheck_iOS
//

import SwiftUI

struct WebViewPage: View {
    let url: URL
    @State private var isLoading = true

    var body: some View {
        ZStack {
            WebView(url: url, isLoading: $isLoading)
                .ignoresSafeArea(edges: .bottom)

            if isLoading {
                ProgressView("Loading...")
                    .padding(12)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
            }
        }
        .navigationBarTitle(url.host ?? "Website", displayMode: .inline)
    }
}
