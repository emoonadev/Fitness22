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

    @State private var scrollToIndex: Int? = nil

    var body: some View {
        ZStack {
            background()

            VStack {
                header()

                Spacer()
                sessions()
                Spacer()
            }
        }
        .onAppear {
            store.send(.onAppear)
        }
        .onChange(of: store.shouldScrollToNextSession) { _, newValue in
            if newValue {
                let nextIncompleteSessionIndex = findNextIncompleteSessionIndex()
                scrollToIndex = nextIncompleteSessionIndex
            }
        }
    }

    func background() -> some View {
        Image(.chapter1Bg)
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
    }

    func header() -> some View {
        VStack {
            Text("MY PLAN")
                .underline()

            Text("CHAPTER 1")
            Text("Welcome Session")
        }
        .padding(.top, 40)
    }

    func sessions() -> some View {
        HorizontalCarouselView(items: store.sessions, recommendedSize: CGSize(width: 300, height: 300), scrollToIndex: scrollToIndex, onScrollComplete: { scrollToIndex = nil }) { session, index in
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
                            .multilineTextAlignment(.center)

                        Text("- \(session.quoteAuthor)")
                    }

                    Spacer()

                    Button(store.completedSessionsIndexes.contains(index) ? "Completed" : "Did It") {
                        if !store.completedSessionsIndexes.contains(index) {
                            store.send(.sessionDidTap(index))
                        }
                    }
                    .frame(minWidth: 100)
                    .foregroundColor(.black)
                    .padding(12)
                    .background(store.completedSessionsIndexes.contains(index) ? .gray : .tiffanyBlue)
                    .cornerRadius(25)
                    .disabled(store.completedSessionsIndexes.contains(index))
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 16)
            }
            .frame(width: 300, height: 300)
            .padding(.horizontal, 16)
        }
        .frame(height: 350)
    }

    private func findNextIncompleteSessionIndex() -> Int? {
        for (index, _) in store.sessions.enumerated() {
            if !store.completedSessionsIndexes.contains(index) {
                return index
            }
        }
        return nil
    }
}
