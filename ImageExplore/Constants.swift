//
//  GeneralImages.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 30/11/2026.
//

import Foundation
import Playgrounds
import SwiftUI

struct ImageType: Identifiable {
    let id = UUID()
    let imageResource: ImageResource
    let title: String
    init(imageResource: ImageResource, title: String = "") {
        self.imageResource = imageResource
        self.title = title

    }
}

let GeneralImages: [ImageType] = [
    ImageType(imageResource: .imgLightening1, title: "Lightening"),
    ImageType(imageResource: .imgNature, title: "Love Nature"),
    ImageType(imageResource: .imgPurpleLightening, title: "Beauty"),
    ImageType(imageResource: .imgRoad, title: "Country Road"),
    ImageType(imageResource: .imgSunset1, title: "Sunset is there"),
    ImageType(imageResource: .imgSunset2, title: "Baby"),
]

let manyImages: [ImageResource] = [
    .img1, .img2, .img3, .img4, .img5,
    .img6, .img7, .img8, .img9, .img10,
    .img11, .img12, .img13, .img14, .img15,
    .img16, .img17, .img18, .img19, .img20,
    .img21, .img22, .img23, .img24, .img25,
    .img26, .img27, .img28, .img29, .img30,
    .img31, .img32, .img33, .img34, .img35,
    .img36, .img37, .img38, .img39, .img40,
    .img41, .img42, .img43, .img44, .img45,
    .img46, .img47, .img48
]

//#Playground {
//    var result = ""
//
//    for i in 1...48 {
//        result += ".img\(i), "
//        if i % 5 == 0 {
//            result += "\n"
//        }
//    }
//    print(result)
//}

let imageFromOnline = "https://picsum.photos/500/600"
