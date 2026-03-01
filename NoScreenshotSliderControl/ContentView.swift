//
//  ContentView.swift
//  NoScreenshotSliderControl
//
//  Created by swiftandcurious on 9/28/25.
//

import SwiftUI

struct ContentView: View {
    @State private var circleSize: CGFloat = 50
    @State private var isProtected: Bool = false
    
    var body: some View {
        VStack {
            Text("Slider Control")
                .font(.title.bold())
            
            Circle()
                .fill(Color.orange)
                .frame(width: circleSize, height: circleSize)
                .frame(width: 220, height: 220)
                .padding()
            
            Text("Adjust the size of the circle:")
            
            Slider(value: $circleSize, in: 5...200)
                .tint(.orange)
                .padding()
            
            Toggle(isOn: $isProtected) {
                Text("Screenshot protected")
            }
            .padding(15)
            
            Spacer()
            
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(uiColor: .systemBackground))
        .if(isProtected) { view in
            view
                .mask {
                    ScreenshotMask()
                        .ignoresSafeArea()
                }
                .background {
                    ContentUnavailableView(
                        "Not allowed",
                        systemImage: "eye.slash.fill",
                        description: Text("Screen recording / snapshot protection active.")
                    )
                }
        }
    }
}

extension View {
    @ViewBuilder
    func `if`<Content: View>(_ condition: Bool,
                             transform: (Self) -> Content) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}

#Preview {
    ContentView()
}

