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
        .alert(item: .constant(store.alertItem)) { alert in
            Alert(
                title: Text(alert.title),
                message: Text(alert.message),
                primaryButton: .default(Text("OK")) {
                },
                secondaryButton: .cancel(Text("Cancel")) {
                }
            )
        }
    }

    func background() -> some View {
        Image(.chapter1Bg)
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
    }

    func header() -> some View {
        ZStack {
            VStack {
                Text("MY PLAN")
                    .underline()
                
                Text("CHAPTER 1")
                Text("Welcome Session")
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 40)
        .overlay(alignment: .topLeading) {
            Button {
                // Display simple alert
            } label: {
                Image(.planInfo)
            }
            .padding(.top, 32)
            .padding(.horizontal, 32)
        }
    }

    func sessions() -> some View {
        HorizontalCarouselView(items: store.sessions, recommendedSize: CGSize(width: 300, height: 300), scrollToIndex: store.scrollToSessionIndex, onScrollComplete: { store.send(.scrollCompleted) } ) { session, index in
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
}
