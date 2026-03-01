//
//  ScreenshotMask.swift
//  NoScreenshotSliderControl
//
//  Created by swiftandcurious on 24/01/2026.
//

import SwiftUI

struct ScreenshotMask: UIViewRepresentable {
        
    func makeUIView(context: Context) -> UIView {
        let view = UITextField()
        view.isSecureTextEntry = true
        view.text = ""
        view.isUserInteractionEnabled = false
        
        if let autoHideLayer = findAutoHideLayer(view: view) {
            autoHideLayer.backgroundColor = UIColor.white.cgColor
            print(autoHideLayer.debugDescription)
        } else {
            view.layer.sublayers?.last?.backgroundColor = UIColor.white.cgColor
        }
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        
    }
    
    func findAutoHideLayer(view: UIView) -> CALayer? {
        if let layers = view.layer.sublayers {
            if let layer = layers.first(where: { layer in
                layer.delegate.debugDescription.contains("UITextLayoutCanvasView")
            }) {
                return layer
            }
        }
        
        return nil
    }
    
}

