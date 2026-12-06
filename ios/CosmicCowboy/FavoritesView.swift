import SwiftUI

struct FavoritesView: View {
    @Environment(AppStore.self) private var store

    var body: some View {
        NavigationStack {
            Group {
                if store.favoriteProducts.isEmpty {
                    ContentUnavailableView("No favorites yet",
                                           systemImage: "heart",
                                           description: Text("Tap the heart on any mix to keep it here."))
                } else {
                    List {
                        ForEach(store.favoriteProducts) { product in
                            NavigationLink(value: product) {
                                ProductRow(product: product)
                            }
                            .listRowBackground(Theme.navyLight)
                        }
                    }
                    .scrollContentBackground(.hidden)
                }
            }
            .background(Theme.background)
            .navigationTitle("Favorites")
            .navigationDestination(for: Product.self) { product in
                ProductDetailView(product: product)
            }
        }
    }
}
