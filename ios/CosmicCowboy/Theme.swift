import SwiftUI

/// Cosmic western palette: deep space navy, gold and desert orange.
enum Theme {
    static let navy = Color(red: 11 / 255, green: 16 / 255, blue: 38 / 255)
    static let navyLight = Color(red: 20 / 255, green: 27 / 255, blue: 61 / 255)
    static let card = Color(red: 26 / 255, green: 35 / 255, blue: 80 / 255)
    static let gold = Color(red: 242 / 255, green: 193 / 255, blue: 78 / 255)
    static let orange = Color(red: 232 / 255, green: 116 / 255, blue: 44 / 255)
    static let text = Color(red: 245 / 255, green: 241 / 255, blue: 230 / 255)
    static let muted = Color(red: 169 / 255, green: 176 / 255, blue: 207 / 255)

    static let background = LinearGradient(
        colors: [Color(red: 42 / 255, green: 31 / 255, blue: 90 / 255), navy, navy, Color(red: 59 / 255, green: 29 / 255, blue: 18 / 255)],
        startPoint: .topTrailing,
        endPoint: .bottomLeading
    )

    static let badgeGradient = LinearGradient(
        colors: [Color(red: 39 / 255, green: 50 / 255, blue: 118 / 255), Color(red: 106 / 255, green: 46 / 255, blue: 42 / 255)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let buttonGradient = LinearGradient(colors: [gold, orange], startPoint: .leading, endPoint: .trailing)
}

/// A rounded card with a gold heading, used on the detail and About screens.
struct InfoCard<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)
                .foregroundStyle(Theme.gold)
            content
                .foregroundStyle(Theme.text)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Theme.navyLight, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

/// The rounded square SF Symbol badge shown for each product.
struct ProductBadge: View {
    let symbol: String
    var size: CGFloat = 44

    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: size * 0.45, weight: .semibold))
            .foregroundStyle(Theme.gold)
            .frame(width: size, height: size)
            .background(Theme.badgeGradient, in: RoundedRectangle(cornerRadius: size * 0.27, style: .continuous))
    }
}
