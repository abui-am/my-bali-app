//
//  Badge.swift
//  MyBaliApp
//
//  Created by Abuidillah Adjie Muliadi on 11/03/26.
//

import SwiftUI

struct Badge: View {
    var text: String = ""
    var color: Color = .white
    var foregroundColor: Color = .primary
    init (_ text: String) {
        self.text = text
    }
    var body: some View {
        Text(text)
            .foregroundColor(foregroundColor)
            .padding(12)
            .background(color)
            .cornerRadius(.infinity)
    }
}

#Preview {
    Badge("Text")
}
