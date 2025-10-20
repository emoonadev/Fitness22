//
//  FrameReader.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import SwiftUI

struct FrameReader: ViewModifier {
    @Binding var rect: CGRect
    var onChange: ((CGRect) -> ())?

    func body(content: Content) -> some View {
        GeometryReader { g -> Color in
            DispatchQueue.main.async {
                let frame = g.frame(in: .global)
                self.rect = frame
                self.onChange?(frame)
            }

            return Color.clear
        }
    }
}

extension View {
    
    func readFrame(rect: Binding<CGRect>) -> some View {
        overlay(Color.clear.modifier(FrameReader(rect: rect)))
    }

    func readFrame(onChange: @escaping (CGRect) -> Void) -> some View {
        overlay(Color.clear.modifier(FrameReader(rect: .constant(.zero), onChange: onChange)))
    }
    
}
