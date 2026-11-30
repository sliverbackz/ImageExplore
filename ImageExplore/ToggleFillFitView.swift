//
//  ToggleFillFitView.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 28/11/2026.
//

import SwiftUI

//struct ToggleFillFitView: View {
//    @State private var scaledToFit = true
//
//    var body: some View {
//        VStack {
//            if scaledToFit {
//                Image(.imgNature)
//                    .resizable()
//                    .scaledToFit()
//                    .clipShape(.rect(cornerRadius:16))
//                    .padding()
//            } else {
//                Image(.imgNature)
//                    .resizable()
//                    .scaledToFill()
//
//            }
//        }
//        .ignoresSafeArea()
//        .onTapGesture {
//            withAnimation {
//                scaledToFit.toggle()
//            }
//        }
//
//    }
//}

struct ToggleFillFitView: View {
    @State private var scaledToFit = true

    private let cornerRadius: Double = 16

    var contentMode: ContentMode {
        scaledToFit ? .fit : .fill
    }

    var padding: Double {
        scaledToFit ? 10 : 0
    }

    var body: some View {
        Image(.imgNature)
            .resizable()
            .aspectRatio(contentMode: contentMode)
            .clipShape(.rect(cornerRadius: cornerRadius))
            .padding(padding)
            .onTapGesture {
                scaledToFit.toggle()
            }
            .ignoresSafeArea()
    }
        
}

#Preview {
    ToggleFillFitView()
}
