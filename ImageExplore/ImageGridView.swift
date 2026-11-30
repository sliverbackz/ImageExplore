//
//  ImageGridView.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 30/11/2026.
//

import SwiftUI

struct ImageGridView: View {
    @State private var columnCount = 2.0
    private let spacing = 12.0
    let images: [ImageResource]
    var columns: [GridItem] {
        Array(
            repeating: GridItem(spacing: spacing),
            count: Int(columnCount)
        )
    }

    var body: some View {
        VStack {
            //MARK: Images
            ScrollView {
                LazyVGrid(columns: columns, spacing: spacing) {
                    ForEach(images, id: \.self) { image in
                        Image(image)
                            .resizable()
                            .aspectRatio(1, contentMode: .fit)
                            .clipShape(.rect(cornerRadius: 10))
                            .shadow(radius: 8)
                    }
                }

            }.scrollIndicators(.hidden)
                .scrollBounceBehavior(.basedOnSize)

            //MARK: Slider
            Slider(value: $columnCount.animation(), in: 1...6)
        }

    }
}

#Preview {
    ImageGridView(images: manyImages)
}
