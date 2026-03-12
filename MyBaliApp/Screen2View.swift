//
//  Screen2View.swift
//  MyBaliApp
//
//  Created by Ivan on 03/03/26.
//

import SwiftUI

struct Screen2View: View {
    var body: some View {
        
        
        List {
            HStack {
                TextField("e.g Kuta", text: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Value@*/.constant("")/*@END_MENU_TOKEN@*/).padding(
                    .leading,12
                )
                Button {
                    //
                } label: {
                    Image(systemName: "line.3.horizontal.decrease")
                        .font(.system(size: 22, weight: .medium))
                        .foregroundColor(.blue)
                        .frame(width: 40, height: 40)
                        .background(Color.white)
                        .clipShape(Circle())
                }
            }
            .padding(12)
            .background(.gray.opacity(0.05))
            .clipped()
            .cornerRadius(.infinity)
            
            ForEach(destinationList) { item in
                DestinationListItem(item)
            }
            
        }.navigationTitle(
            "Search"
        )
    }
}

func renderSecondData(destinationList: DestinationList) -> String {
    var halalText: String {
        switch destinationList.halal {
        case "full":
            return "Fully Halal"
        case "partial":
            return "Partially Halal"
        case "none":
            return "Not Halal"
        default:
            return "Not Halal"
        }
    }
    return "\(destinationList.type) • 🍴\(halalText)"
}

struct DestinationListItem: View {
    var data: DestinationList
    init (_ destinationList: DestinationList) {
        self.data = destinationList
    }
    
    var body: some View {
        HStack(spacing: 20) {
            Image(data.image)
                .resizable()
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .frame( width: 80, height: 80)
            
            VStack(alignment: .leading) {
                Text(data.name)
                    .font(.headline)
                Text(renderSecondData(destinationList:   data))
                Text("Rp. \(data.priceRangeFrom)-\(data.priceRangeTo)")
                    .font(.subheadline)
                    .foregroundStyle(.gray)
            }
        }
    }
}

#Preview {
    Screen2View()
}
