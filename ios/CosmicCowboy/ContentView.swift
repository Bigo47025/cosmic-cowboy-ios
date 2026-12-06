import SwiftUI

struct ContentView: View {
    @Environment(AppStore.self) private var store

    var body: some View {
        TabView {
            ShopView()
                .tabItem { Label("Shop", systemImage: "sparkles") }
            FavoritesView()
                .tabItem { Label("Favorites", systemImage: "heart") }
            OrderView()
                .tabItem { Label("Order", systemImage: "list.bullet.clipboard") }
                .badge(store.itemCount)
            AboutView()
                .tabItem { Label("About", systemImage: "star") }
        }
        .tint(Theme.gold)
    }
}

#Preview {
    ContentView()
        .environment(AppStore())
        .preferredColorScheme(.dark)
}
