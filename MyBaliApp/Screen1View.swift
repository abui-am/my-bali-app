//
//  Screen1View.swift
//  MyBaliApp
//
//  Created by Ivan on 03/03/26.
//

import SwiftUI

struct Screen1View: View {
    var body: some View {
        
        VStack {
            HStack(alignment: .center) {
                Text("Hello, Abui!")
                    .bold()
                    .font(.title2)
                Spacer()
                Image("")
            }
            VStack(alignment:.leading, spacing: 32) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("My Bali Exploration")
                        .font(.largeTitle)
                        .bold()
                    Text("Added place: 6")
                }
            Map()
            }
        }
        .padding(24)
    }
}

#Preview {
    Screen1View()
}
