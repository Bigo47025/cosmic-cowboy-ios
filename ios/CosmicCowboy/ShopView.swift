import SwiftUI

struct ShopView: View {
    @State private var query = ""
    @State private var filter: ProductGroup? = nil

    private var filtered: [Product] {
        let q = query.trimmingCharacters(in: .whitespaces).lowercased()
        return Product.catalog.filter { product in
            let groupMatches = filter == nil || product.group == filter
            let textMatches = q.isEmpty
                || product.name.lowercased().contains(q)
                || product.tagline.lowercased().contains(q)
                || product.summary.lowercased().contains(q)
            return groupMatches && textMatches
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HeroCard()
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color.clear)
                }

                Section {
                    Picker("Category", selection: $filter) {
                        Text("All").tag(ProductGroup?.none)
                        ForEach(ProductGroup.allCases) { group in
                            Text(group.shortTitle).tag(ProductGroup?.some(group))
                        }
                    }
                    .pickerStyle(.segmented)
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                }

                ForEach(ProductGroup.allCases) { group in
                    let items = filtered.filter { $0.group == group }
                    if !items.isEmpty {
                        Section(group.title) {
                            ForEach(items) { product in
                                NavigationLink(value: product) {
                                    ProductRow(product: product)
                                }
                                .listRowBackground(Theme.navyLight)
                            }
                        }
                    }
                }

                if filtered.isEmpty {
                    ContentUnavailableView.search(text: query)
                        .listRowBackground(Color.clear)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Theme.background)
            .navigationTitle("Shop")
            .navigationDestination(for: Product.self) { product in
                ProductDetailView(product: product)
            }
            .searchable(text: $query, prompt: "Search mixes")
        }
    }
}

struct HeroCard: View {
    var body: some View {
        HStack(spacing: 14) {
            Image("Logo")
                .resizable()
                .scaledToFill()
                .frame(width: 64, height: 64)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            VStack(alignment: .leading, spacing: 2) {
                Text("Cosmic Cowboy")
                    .font(.title2.bold())
                    .foregroundStyle(Theme.gold)
                Text("Homestead goods with a little stardust.")
                    .font(.subheadline)
                    .foregroundStyle(Theme.text.opacity(0.85))
            }
            Spacer(minLength: 0)
        }
        .padding(18)
        .background(
            LinearGradient(colors: [Color(red: 29 / 255, green: 42 / 255, blue: 107 / 255),
                                    Color(red: 58 / 255, green: 30 / 255, blue: 92 / 255),
                                    Color(red: 138 / 255, green: 58 / 255, blue: 27 / 255)],
                           startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 22, style: .continuous)
        )
    }
}

struct ProductRow: View {
    @Environment(AppStore.self) private var store
    let product: Product

    var body: some View {
        HStack(spacing: 12) {
            ProductBadge(symbol: product.symbol)
            VStack(alignment: .leading, spacing: 2) {
                Text(product.name)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(Theme.text)
                Text(product.tagline)
                    .font(.subheadline)
                    .foregroundStyle(Theme.muted)
                    .lineLimit(1)
            }
            Spacer(minLength: 0)
            Button {
                store.toggleFavorite(product)
            } label: {
                Image(systemName: store.isFavorite(product) ? "heart.fill" : "heart")
                    .foregroundStyle(store.isFavorite(product) ? Theme.orange : Theme.muted)
                    .font(.title3)
            }
            .buttonStyle(.borderless)
            .accessibilityLabel(store.isFavorite(product) ? "Remove from favorites" : "Add to favorites")
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ShopView()
        .environment(AppStore())
        .preferredColorScheme(.dark)
}
