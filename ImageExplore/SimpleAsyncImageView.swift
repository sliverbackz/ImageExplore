//
//  SimpleAsyncImageView.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 01/12/2026.
//

import SwiftUI

struct SimpleAsyncImageView: View {
    let url: String
    var body: some View {
        AsyncImage(url: URL(string: url))
    }
}

#Preview {
    SimpleAsyncImageView(url: imageFromOnline)
}
