//
//  DataStore.swift
//  MyBaliApp
//
//  Central place for static demo data used across screens.
//

import SwiftUI

// MARK: - Models



struct Emoji: Identifiable {
    var id: UUID = UUID()
    var loc: [Double] = []
    let text: String
    var name: String
}

struct DestinationList: Identifiable {
    var id: UUID

    var image: ImageResource
    var name: String
    var type: String      // beach, restaurant
    var halal: String     // partial, full, none
    var priceRangeFrom: any Numeric
    var priceRangeTo: any Numeric
    var emoji: Emoji
}

// MARK: - Data (one source: destination + map emoji per place)

var destinationList: [DestinationList] = [
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Ubud 🌾",
        type: "beach",
        halal: "partial",
        priceRangeFrom: 100_000,
        priceRangeTo: 200_000,
        emoji: Emoji(loc: [150, 70], text: "🌾", name: "Ubud 🌾")
    ),
    DestinationList(
        id: UUID(),
        image: .nusaDua,
        name: "Nusa Dua 🏝️",
        type: "beach",
        halal: "full",
        priceRangeFrom: 50_000,
        priceRangeTo: 100_000,
        emoji: Emoji(loc: [300, 100], text: "🌊", name: "Nusa Dua 🏝️")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Seminyak 🌅",
        type: "beach",
        halal: "partial",
        priceRangeFrom: 120_000,
        priceRangeTo: 250_000,
        emoji: Emoji(loc: [120, 120], text: "🌅", name: "Seminyak 🌅")
    ),
    DestinationList(
        id: UUID(),
        image: .nusaDua,
        name: "Canggu 🏄‍♂️",
        type: "beach",
        halal: "partial",
        priceRangeFrom: 80_000,
        priceRangeTo: 180_000,
        emoji: Emoji(loc: [100, 130], text: "🏄‍♂️", name: "Canggu 🏄‍♂️")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Kuta 🌴",
        type: "beach",
        halal: "none",
        priceRangeFrom: 70_000,
        priceRangeTo: 160_000,
        emoji: Emoji(loc: [130, 140], text: "🌴", name: "Kuta 🌴")
    ),
    DestinationList(
        id: UUID(),
        image: .nusaDua,
        name: "Sanur 🌊",
        type: "beach",
        halal: "full",
        priceRangeFrom: 60_000,
        priceRangeTo: 140_000,
        emoji: Emoji(loc: [280, 130], text: "🌊", name: "Sanur 🌊")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Jimbaran 🐟",
        type: "restaurant",
        halal: "partial",
        priceRangeFrom: 150_000,
        priceRangeTo: 350_000,
        emoji: Emoji(loc: [180, 180], text: "🐟", name: "Jimbaran 🐟")
    ),
    DestinationList(
        id: UUID(),
        image: .nusaDua,
        name: "Uluwatu ⛅️",
        type: "beach",
        halal: "none",
        priceRangeFrom: 90_000,
        priceRangeTo: 220_000,
        emoji: Emoji(loc: [160, 80], text: "⛅️", name: "Uluwatu ⛅️")
    ),
    // Map-only pins (no list fields used for search)
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Fat Tony Burger",
        type: "restaurant",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [200, 80], text: "🍳", name: "Fat Tony Burger")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Fat Tony Burger",
        type: "restaurant",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [190, 120], text: "🍳", name: "Fat Tony Burger")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Fat Tony Burger",
        type: "restaurant",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [140, 100], text: "🍔", name: "Fat Tony Burger")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Pantai Kapuk",
        type: "beach",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [300, 90], text: "🏖️", name: "Pantai Kapuk")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Pantai Kapuk 2",
        type: "beach",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [280, 70], text: "🏖️", name: "Pantai Kapuk 2")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Pantai Kapuk 3",
        type: "beach",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [260, 60], text: "🏖️", name: "Pantai Kapuk 3")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Pantai Kapuk 4",
        type: "beach",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [240, 30], text: "🏖️", name: "Pantai Kapuk 4")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Pantai Belanda",
        type: "beach",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [20, 30], text: "🏖️", name: "Pantai Belanda")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Mount Agung",
        type: "mountain",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [100, 50], text: "⛰️", name: "Mount Agung")
    ),
    DestinationList(
        id: UUID(),
        image: .ubud,
        name: "Mount Subang",
        type: "mountain",
        halal: "none",
        priceRangeFrom: 0,
        priceRangeTo: 0,
        emoji: Emoji(loc: [200, 100], text: "⛰️", name: "Mount Subang")
    )
]

/// Map pins derived from the single dataset.
var emojis: [Emoji] { destinationList.map(\.emoji) }
