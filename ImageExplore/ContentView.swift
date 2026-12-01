//
//  ContentView.swift
//  ImageExplore
//
//  Created by Zin Min Tun on 28/11/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Local Images") {
                    NavigationLink {
                        BackgroundImageView()
                    } label: {
                        DemoLinkView(
                            demoTitle: "Background",
                            demoSubtitle: "Explore Background Images",
                            icon: "app.background.dotted"

                        )
                    }

                    NavigationLink {
                        ScrollingImagesView(images: GeneralImages)
                    } label: {
                        DemoLinkView(
                            demoTitle: "Scrolling Images",
                            demoSubtitle: "Explore Scrolling Images",
                            icon: "scroll"
                        )
                    }

                    NavigationLink {
                        ImageGridView(images: manyImages)
                    } label: {
                        DemoLinkView(
                            demoTitle: "Images in GridView",
                            demoSubtitle: "Explore Dynamic Grid Images",
                            icon: "square.grid.3x3.fill"
                        )

                    }

                }

                Section("Remote Images") {
                    NavigationLink {
                        SimpleAsyncImageView(url: imageFromOnline)
                    } label: {
                        DemoLinkView(
                            demoTitle: "Async Image",
                            demoSubtitle: "Load an image from Url",
                            icon: "arrow.down.circle"
                        )
                    }
                    
                    
                    NavigationLink {
                        ExploringAsyncImageView(url: imageFromOnline)
                    } label: {
                        DemoLinkView(
                            demoTitle: "Async Image with placeholders",
                            demoSubtitle: "Load an image with status",
                            icon: "photo.artframe.circle.fill"
                        )
                    }
                    
                    
                }

                Section("Layout") {
                    NavigationLink {
                        ToggleFillFitView()
                    } label: {
                        DemoLinkView(
                            demoTitle: "Toggle Fill Fit Image View",
                            demoSubtitle: "Toggle Fill Fit Image View",
                            icon: "text.below.photo.fill"
                            
                        )
                    }
                }
            }
            .navigationTitle("Image Exploration")
        }
    }
}

#Preview {
    ContentView()
}
