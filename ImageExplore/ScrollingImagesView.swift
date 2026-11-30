//
//  ScrollingImageView.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 30/11/2026.
//

import SwiftUI

struct ScrollingImagesView: View {
    let images: [ImageType]

    @State private var showName: Bool = true

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(images) { image in
                    ZStack(alignment: .bottomTrailing) {
                        Image(image.imageResource)
                            .resizable()
                            .scaledToFit()
                            .clipShape(.rect(cornerRadius: 20))
                            .shadow(radius: 10)

                        Text(image.title)
                            .foregroundStyle(.white)
                            .fontWeight(.thin)
                            .bold()
                            .padding()
                            .opacity(showName ? 1 : 0)
                    }
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.4)) {
                            showName.toggle()
                        }

                    }
                }
            }
            .padding()

        }.scrollIndicators(.hidden)
    }
}

#Preview {
    ScrollingImagesView(images: GeneralImages)
}
