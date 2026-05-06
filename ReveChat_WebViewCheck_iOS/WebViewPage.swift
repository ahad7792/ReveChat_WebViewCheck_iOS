//
//  WebViewPage.swift
//  ReveChat_WebViewCheck_iOS
//

import SwiftUI

struct WebViewPage: View {
    struct PopupURLItem: Identifiable {
        let id = UUID()
        let url: URL
    }

    let url: URL
    @State private var isLoading = true
    @State private var popupItem: PopupURLItem?
    @State private var isPopupLoading = true

    var body: some View {
        ZStack {
            WebView(
                url: url,
                isLoading: $isLoading,
                onPopupRequest: { popupURL in
                    popupItem = PopupURLItem(url: popupURL)
                }
            )
                .ignoresSafeArea(edges: .bottom)

            if isLoading {
                ProgressView("Loading...")
                    .padding(12)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
            }
        }
        .navigationBarTitle(url.host ?? "Website", displayMode: .inline)
        .fullScreenCover(item: $popupItem, onDismiss: {
            isPopupLoading = true
        }) { item in
            NavigationView {
                ZStack {
                    WebView(url: item.url, isLoading: $isPopupLoading)
                        .ignoresSafeArea(edges: .bottom)

                    if isPopupLoading {
                        ProgressView("Opening call...")
                            .padding(12)
                            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                    }
                }
                .navigationTitle("Call")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Close") {
                            popupItem = nil
                        }
                    }
                }
            }
        }
    }
}
