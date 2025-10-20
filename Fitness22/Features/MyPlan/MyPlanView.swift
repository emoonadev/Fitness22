//
//  MyPlanView.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import SwiftUI

struct MyPlanView: View {
    let items: [Color] = (1...10).map { _ in Self.randomColor }
    
    var body: some View {
        HorizontalCarouselView(items: items) { color, index in
            RoundedRectangle(cornerRadius: 25)
                .fill(color.gradient)
                .frame(width: 200, height: 200)
                .padding(.horizontal, 4)
        }
    }
}

// MARK: - Helper
private extension MyPlanView {
    static var randomColor: Color {
        Color(
            hue: Double.random(in: 0...1),
            saturation: Double.random(in: 0.5...1),
            brightness: Double.random(in: 0.7...1)
        )
    }
}

#Preview {
    MyPlanView()
}
