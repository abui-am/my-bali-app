//
//  ContentView.swift
//  MyBaliApp
//
//  Created by Ivan on 03/03/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .home

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Group {
                    switch selectedTab {
                    case .home:
                        Screen1View()
                    case .add:
                        Screen3View()
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                Navbar(selectedTab: $selectedTab)
                    .padding(.horizontal, 24)
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    ContentView()
}
