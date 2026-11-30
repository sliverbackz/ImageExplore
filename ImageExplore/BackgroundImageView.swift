//
//  BackgroundView.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 28/11/2026.
//

import SwiftUI

struct BackgroundImageView: View {

    let opacity: Double

    init(opacity: Double = 1.0) {
        self.opacity = opacity
    }

    var body: some View {
        Image(.imgNature)
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
            .opacity(opacity)
    }
}

#Preview {
    BackgroundImageView()
}
