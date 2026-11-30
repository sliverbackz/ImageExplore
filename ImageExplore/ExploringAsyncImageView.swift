//
//  ExploringAsyncImageView.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 30/11/2026.
//

import SwiftUI

struct ExploringAsyncImageView: View {
    let url: String
    var body: some View {
        ScrollView {
            AsyncImage(url: URL(string: url)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .frame(height: 300)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                        .clipShape(.rect(cornerRadius: 16))
                case .failure(_):
                    ContentUnavailableView(
                        "Unable to Load Image",
                        systemImage: "photo",
                        description: Text(
                            "Please check your internet connection"
                        )
                    )

                @unknown default:
                    EmptyView()
                }
            }
        }
        .padding()
        .scrollBounceBehavior(.basedOnSize)
    }
}

#Preview {
    ExploringAsyncImageView(
        url: imageFromOnline
    )
}
