//
//  Map.swift
//  MyBaliApp
//
//  Created by Abuidillah Adjie Muliadi on 11/03/26.
//

import SwiftUI


struct Emoji : Identifiable{
    var id: UUID = UUID()
    var loc: [Double] = []
    let text: String
    var name : String
}

struct Map: View {
    var emojis: [Emoji] = [
        Emoji(loc: [100,50] , text: "⛰️", name : "Mount Agung"  ),
        Emoji(loc: [200,100] , text: "⛰️", name : "Mount Subang"),
        Emoji(loc: [300,100] , text: "🌊", name : "Nusa Dua"),
        Emoji(loc: [200,80] , text: "🍳", name: "Fat Tony Burger"),
        Emoji(loc: [190,120] , text: "🍳", name: "Fat Tony Burger"),
        Emoji(loc: [140,100] , text: "🍔",name: "Fat Tony Burger"),
        Emoji(loc: [300,90], text : "🏖️",  name: "Pantai Kapuk"),
        Emoji(loc: [280,70], text : "🏖️",  name: "Pantai Kapuk 2"),
        Emoji(loc: [260,60], text : "🏖️",  name: "Pantai Kapuk 3"),
        Emoji(loc: [240,30], text : "🏖️",  name: "Pantai Kapuk 4"),
        Emoji(loc: [20,30], text : "🏖️",  name: "Pantai Belanda"),
        Emoji(loc: [30,20], text : "🏖️",  name: "Pantai Belanda")
        
        
    ]
    var body: some View {
        VStack() {
            VStack {
                Image(.map)
                    .overlay(
                        ForEach(emojis) { emoji in
                                EmojiPin(emoji: emoji)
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
                HStack(spacing: 12) {
                    Badge("2 Mountains")
                    Badge("1 Beach")
                }
                .padding(12)
            }
            , alignment: .topLeading
        )
        .overlay(
            VStack(alignment: .leading) {
                Text("Recent:")
                Badge("⛰️ Mount Agung")
            }.padding(12)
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
