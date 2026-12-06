import Foundation
import Observation

struct OrderLine: Identifiable, Codable, Hashable {
    let productID: String
    let size: String
    var quantity: Int

    var id: String { productID + "|" + size }
}

/// Favorites, the order list and the optional order details, saved on this iPhone.
@Observable
final class AppStore {
    var favorites: Set<String> = []
    var lines: [OrderLine] = []
    var customerName: String = ""
    var pickupDay: String = ""
    var notes: String = ""

    private let defaults: UserDefaults
    private let key = "cosmicCowboy.state.v1"

    private struct Saved: Codable {
        var favorites: [String]
        var lines: [OrderLine]
        var customerName: String
        var pickupDay: String
        var notes: String
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: key),
           let saved = try? JSONDecoder().decode(Saved.self, from: data) {
            favorites = Set(saved.favorites)
            lines = saved.lines.filter { Product.find($0.productID) != nil }
            customerName = saved.customerName
            pickupDay = saved.pickupDay
            notes = saved.notes
        }
    }

    func save() {
        let saved = Saved(favorites: Array(favorites).sorted(), lines: lines,
                          customerName: customerName, pickupDay: pickupDay, notes: notes)
        if let data = try? JSONEncoder().encode(saved) {
            defaults.set(data, forKey: key)
        }
    }

    // MARK: Favorites

    func isFavorite(_ product: Product) -> Bool {
        favorites.contains(product.id)
    }

    func toggleFavorite(_ product: Product) {
        if favorites.contains(product.id) {
            favorites.remove(product.id)
        } else {
            favorites.insert(product.id)
        }
        save()
    }

    var favoriteProducts: [Product] {
        Product.catalog.filter { favorites.contains($0.id) }
    }

    // MARK: Order

    var itemCount: Int {
        lines.reduce(0) { $0 + $1.quantity }
    }

    func add(_ product: Product, size: String, quantity: Int) {
        if let index = lines.firstIndex(where: { $0.productID == product.id && $0.size == size }) {
            lines[index].quantity = min(99, lines[index].quantity + quantity)
        } else {
            lines.append(OrderLine(productID: product.id, size: size, quantity: quantity))
        }
        save()
    }

    func setQuantity(_ quantity: Int, for lineID: String) {
        guard let index = lines.firstIndex(where: { $0.id == lineID }) else { return }
        if quantity <= 0 {
            lines.remove(at: index)
        } else {
            lines[index].quantity = min(99, quantity)
        }
        save()
    }

    func remove(at offsets: IndexSet) {
        for index in offsets.sorted(by: >) {
            lines.remove(at: index)
        }
        save()
    }

    func clearOrder() {
        lines.removeAll()
        save()
    }

    /// The plain-text note handed to the iOS share sheet.
    var orderNote: String {
        var text = "Cosmic Cowboy order request\n"
        for line in lines {
            guard let product = Product.find(line.productID) else { continue }
            let size = line.size == "Jar" ? "" : " (\(line.size))"
            text += "\n• \(line.quantity) × \(product.name)\(size)"
        }
        let name = customerName.trimmingCharacters(in: .whitespacesAndNewlines)
        let pickup = pickupDay.trimmingCharacters(in: .whitespacesAndNewlines)
        let extra = notes.trimmingCharacters(in: .whitespacesAndNewlines)
        if !name.isEmpty || !pickup.isEmpty || !extra.isEmpty { text += "\n" }
        if !name.isEmpty { text += "\nName: \(name)" }
        if !pickup.isEmpty { text += "\nPreferred pickup: \(pickup)" }
        if !extra.isEmpty { text += "\nNotes: \(extra)" }
        text += "\n\nPickup in Greendale, Indiana. Sent from the Cosmic Cowboy app."
        return text
    }
}
