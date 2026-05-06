//
//  ContentView.swift
//  ReveChat_WebViewCheck_iOS
//
//  Created by Ahad on 6/5/26.
//

import SwiftUI
import UIKit

struct ContentView: View {
    @State private var urlText: String = "https://hamid1919.blogspot.com/"
    @State private var currentURL: URL?
    @State private var shouldNavigateToWebView = false
    @State private var showInvalidURLMessage = false

    var body: some View {
        NavigationView {
            VStack(spacing: 12) {
                TextField("Enter website URL", text: $urlText)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled(true)
                    .keyboardType(.URL)
                    .textFieldStyle(.roundedBorder)

                Button("Go to url") {
                    loadTypedURL()
                }
                .buttonStyle(.borderedProminent)

                if showInvalidURLMessage {
                    Text("Please enter a valid URL.")
                        .foregroundStyle(.red)
                        .font(.footnote)
                }

                NavigationLink(
                    destination: Group {
                        if let url = currentURL {
                            WebViewPage(url: url)
                        }
                    },
                    isActive: $shouldNavigateToWebView
                ) {
                    EmptyView()
                }
                .hidden()

                Spacer(minLength: 0)
            }
            .padding(.horizontal)
            .padding(.top)
            .contentShape(Rectangle())
            .onTapGesture {
                UIApplication.shared.dismissKeyboard()
            }
            .navigationBarTitle("WebView Check", displayMode: .large)
        }
    }

    private func loadTypedURL() {
        var value = urlText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else {
            showInvalidURLMessage = true
            return
        }

        if !value.lowercased().hasPrefix("http://") && !value.lowercased().hasPrefix("https://") {
            value = "https://\(value)"
        }

        if let parsedURL = URL(string: value), parsedURL.host != nil {
            currentURL = parsedURL
            showInvalidURLMessage = false
            shouldNavigateToWebView = true
        } else {
            showInvalidURLMessage = true
        }
    }
}

private extension UIApplication {
    func dismissKeyboard() {
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

#Preview {
    ContentView()
}
