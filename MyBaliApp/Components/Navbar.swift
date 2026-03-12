//
//  Navbar.swift
//  MyBaliApp
//
//  Created by Abuidillah Adjie Muliadi on 11/03/26.
//
import SwiftUI

enum AppTab: String, CaseIterable {
    case home
    case add
}

struct Navbar: View {
    @Binding var selectedTab: AppTab
    
    var body: some View {
        HStack(spacing: 24) {
            HStack(spacing: 0) {
                HStack(spacing: 24) {
                    
                    NavBarItem(icon: "house.fill", label: "Home", isSelected: selectedTab == .home) {
                        selectedTab = .home
                    }
                    
                    NavBarItem(icon: "plus", label: "Add", isSelected: selectedTab == .add) {
                        selectedTab = .add
                    }
                    
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(.gray.opacity(0.05))
            .clipShape(Capsule())
            NavBarSearchButton()
        }
    }
}

struct NavBarItem: View {
    let icon: String
    let label: String
    var isSelected: Bool = false
    var action: () -> Void = {}
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(
                        isSelected ? .blue : .secondary
                    )
                    .frame(height: 36)
                    .frame(maxWidth: 60)
                    .background(Color(.systemBackground))
                    .clipShape(Capsule())
                Text(label)
                    .font(.caption)
                    .foregroundColor(isSelected ?
                        .blue : .primary)
            }
        }
        .buttonStyle(.plain)
    }
}

struct NavBarSearchButton: View {
    var body: some View {
        NavigationLink{
            Screen2View()
        } label: {

            Image(systemName: "magnifyingglass")
                .font(.system(size: 22, weight: .medium))
                .foregroundColor(.white)
                .frame(width: 56, height: 56)
                .background(Color.blue)
                .clipShape(Circle())
            
            
        }
    }
}

#Preview {
    ZStack {
        VStack {
            Spacer()
            Navbar(selectedTab: .constant(.home))
                .padding(.horizontal, 24)
        }
    }
}
