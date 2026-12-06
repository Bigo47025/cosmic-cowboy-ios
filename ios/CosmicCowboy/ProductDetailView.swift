import SwiftUI

struct ProductDetailView: View {
    @Environment(AppStore.self) private var store
    let product: Product

    @State private var size = ""
    @State private var quantity = 1
    @State private var addedCount = 0
    @State private var showAdded = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                VStack(spacing: 8) {
                    ProductBadge(symbol: product.symbol, size: 96)
                        .shadow(color: Theme.orange.opacity(0.3), radius: 16, y: 8)
                    Text(product.name)
                        .font(.title.bold())
                        .foregroundStyle(Theme.text)
                        .multilineTextAlignment(.center)
                    Text(product.tagline)
                        .foregroundStyle(Theme.gold)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 8)

                InfoCard(title: "About this mix") {
                    Text(product.summary)
                }

                InfoCard(title: "How to use") {
                    VStack(alignment: .leading, spacing: 10) {
                        ForEach(Array(product.steps.enumerated()), id: \.offset) { index, step in
                            HStack(alignment: .top, spacing: 10) {
                                Text("\(index + 1)")
                                    .font(.subheadline.bold())
                                    .foregroundStyle(Theme.navy)
                                    .frame(width: 24, height: 24)
                                    .background(Theme.gold, in: Circle())
                                Text(step)
                            }
                        }
                        Text("General tips only. Always follow the directions on your jar label.")
                            .font(.footnote)
                            .foregroundStyle(Theme.muted)
                    }
                }

                InfoCard(title: "Cowboy tips") {
                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(product.tips, id: \.self) { tip in
                            Label(tip, systemImage: "star.fill")
                                .labelStyle(TipLabelStyle())
                        }
                    }
                }

                InfoCard(title: "Add to your order") {
                    VStack(alignment: .leading, spacing: 12) {
                        if product.sizes.count > 1 {
                            Picker("Jar size", selection: $size) {
                                ForEach(product.sizes, id: \.self) { Text($0).tag($0) }
                            }
                            .pickerStyle(.segmented)
                        }
                        Stepper("Quantity: \(quantity)", value: $quantity, in: 1...99)
                        Button {
                            store.add(product, size: size.isEmpty ? product.sizes[0] : size, quantity: quantity)
                            addedCount += 1
                            showAdded = true
                        } label: {
                            Text(showAdded ? "Added to Order" : "Add to Order")
                                .font(.headline)
                                .foregroundStyle(Theme.navy)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(Theme.buttonGradient, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                        .sensoryFeedback(.success, trigger: addedCount)
                    }
                }
            }
            .padding(16)
        }
        .background(Theme.background)
        .navigationTitle(product.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    store.toggleFavorite(product)
                } label: {
                    Image(systemName: store.isFavorite(product) ? "heart.fill" : "heart")
                        .foregroundStyle(store.isFavorite(product) ? Theme.orange : Theme.gold)
                }
                .accessibilityLabel(store.isFavorite(product) ? "Remove from favorites" : "Add to favorites")
            }
        }
        .onAppear {
            if size.isEmpty {
                size = product.sizes.count > 1 ? product.sizes[1] : product.sizes[0]
            }
        }
        .onChange(of: quantity) { showAdded = false }
        .onChange(of: size) { showAdded = false }
    }
}

private struct TipLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .top, spacing: 8) {
            configuration.icon
                .font(.caption)
                .foregroundStyle(Theme.orange)
                .padding(.top, 4)
            configuration.title
        }
    }
}

#Preview {
    NavigationStack {
        ProductDetailView(product: Product.catalog[0])
    }
    .environment(AppStore())
    .preferredColorScheme(.dark)
}
