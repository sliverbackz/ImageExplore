//
//  DemoLinkView.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 01/12/2026.
//

import SwiftUI

struct DemoLinkView: View {

    let demoTitle: String
    let demoSubtitle: String
    let icon: String
    var body: some View {
        Label(
            title: {
                VStack(alignment: .leading, spacing: 4) {
                    Text(demoTitle)
                    Text(demoSubtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            },
            icon: {
                Image(systemName: icon)
            }
        )
    }
}

#Preview {
    DemoLinkView(
        demoTitle: "Background",
        demoSubtitle: "Explore Background Images",
        icon: "app.background.dotted"
    )
}
