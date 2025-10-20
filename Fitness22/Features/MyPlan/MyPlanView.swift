//
//  MyPlanView.swift
//  Fitness22
//
//  Created by Mickael Belhassen on 20/10/2025.
//

import ComposableArchitecture
import SwiftUI

struct MyPlanView: View {
    let store: StoreOf<MyPlanFeature>

    var body: some View {
        ZStack {
            background()
            sessions()
        }
        .onAppear {
            store.send(.onAppear)
        }
    }

    func background() -> some View {
        Image(.chapter1Bg)
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
    }

    func sessions() -> some View {
        GeometryReader { proxy in
            HorizontalCarouselView(items: store.sessions) { session, index in
                ZStack(alignment: .top) {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(.white.opacity(0.85))
                    
                    VStack {
                        VStack {
                            Text(session.chapterName)
                            
                            Divider()
                            
                            HStack {
                                Label("\(session.length) min", image: .sessionDuration)
                                Label(session.difficulty.rawValue, image: session.difficulty.imageName)
                            }
                        }
                        .padding()
                        
                        Spacer()
                        
                        VStack {
                            Text("\"\(session.quote)\"")
                                .font(.caption)
                                .italic()
                                .multilineTextAlignment(.center)
                                .lineLimit(3)
                            
                            Text("- \(session.quoteAuthor)")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Button("Start") {
                            store.send(.sessionTapped(index))
                        }
                        .frame(minWidth: 100)
                        .foregroundColor(.black)
                        .padding(12)
                        .background(.tiffanyBlue)
                        .cornerRadius(25)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 16)
                }
                .frame(width: proxy.size.width * 0.7, height: proxy.size.width * 0.7)
                .padding(.horizontal, 12)
            }
        }
    }
}
