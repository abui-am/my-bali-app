//
//  Map.swift
//  MyBaliApp
//
//  Created by Abuidillah Adjie Muliadi on 11/03/26.
//

import SwiftUI

struct Map: View {
    
    var body: some View {
        VStack() {
            VStack {
                Image(.map)
                    .overlay(
                        ForEach(destinationList) { place in
                            EmojiPin(emoji: place.emoji)
                        }
                    )
            }
            .frame(
                minWidth: 0,
                maxWidth: .infinity,
                minHeight: 0,
                maxHeight: .infinity,
            )
        }
        .frame(height: 480)
        .overlay(
            VStack {
                let byType = Dictionary(grouping: destinationList, by: \.type)
                HStack(spacing: 12) {
                    ForEach(Array(byType.keys.sorted()), id: \.self) { type in
                        let count = byType[type]?.count ?? 0
                        Badge("\(count) \(type.capitalized)")
                    }
                }
                .padding(12)
            }
            , alignment: .topLeading
        )
        .overlay(
            VStack(alignment: .leading) {
                Text("Recent:")
                if let last = destinationList.last {
                    Badge("\(last.emoji.text) \(last.name)")
                }
            }
            .padding(12)
            , alignment: .bottomLeading
        )
        .background(.gray.opacity(0.05))
        .cornerRadius(24)
    }
}

struct EmojiPin: View {
    var emoji: Emoji
    @State private var animate = false
    var body: some View {
        ZStack {
            Text(emoji.text)
                .position(
                    x: emoji.loc[0],
                    y: emoji.loc[1]
                ).font(.title)
                .scaleEffect(animate ? 1 : 0.8)
                .animation(.spring(response: 0.8, dampingFraction: 0.8), value: animate)
        }.onAppear {
            animate = true
        }
    }
}
#Preview {
    Map()
}
