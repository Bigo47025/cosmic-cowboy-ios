import SwiftUI

struct OrderView: View {
    @Environment(AppStore.self) private var store
    @State private var confirmClear = false

    var body: some View {
        @Bindable var store = store

        NavigationStack {
            Group {
                if store.lines.isEmpty {
                    ContentUnavailableView("Your order is empty",
                                           systemImage: "list.bullet.clipboard",
                                           description: Text("Open any mix and tap Add to Order."))
                } else {
                    List {
                        Section("Items") {
                            ForEach(store.lines) { line in
                                OrderLineRow(line: line)
                                    .listRowBackground(Theme.navyLight)
                            }
                            .onDelete { offsets in
                                store.remove(at: offsets)
                            }
                        }

                        Section("Details (optional)") {
                            TextField("Your name", text: $store.customerName)
                                .textContentType(.name)
                            TextField("Preferred pickup day", text: $store.pickupDay)
                            TextField("Notes", text: $store.notes, axis: .vertical)
                                .lineLimit(2...5)
                        }
                        .listRowBackground(Theme.navyLight)

                        Section("Order note preview") {
                            Text(store.orderNote)
                                .font(.system(.footnote, design: .monospaced))
                                .foregroundStyle(Theme.text)
                                .textSelection(.enabled)
                        }
                        .listRowBackground(Theme.navyLight)

                        Section {
                            ShareLink(item: store.orderNote, subject: Text("Cosmic Cowboy order")) {
                                Label("Share Order Note", systemImage: "square.and.arrow.up")
                                    .font(.headline)
                                    .foregroundStyle(Theme.gold)
                            }
                            Button("Clear Order", role: .destructive) {
                                confirmClear = true
                            }
                        } footer: {
                            Text("No payment happens in the app. Share the note by Messages, Mail or any app.")
                        }
                        .listRowBackground(Theme.navyLight)
                    }
                    .scrollContentBackground(.hidden)
                }
            }
            .background(Theme.background)
            .navigationTitle("Build an Order")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    if !store.lines.isEmpty {
                        EditButton()
                    }
                }
            }
            .confirmationDialog("Clear your whole order?", isPresented: $confirmClear, titleVisibility: .visible) {
                Button("Clear Order", role: .destructive) {
                    store.clearOrder()
                }
            }
            .onChange(of: store.customerName) { store.save() }
            .onChange(of: store.pickupDay) { store.save() }
            .onChange(of: store.notes) { store.save() }
        }
    }
}

struct OrderLineRow: View {
    @Environment(AppStore.self) private var store
    let line: OrderLine

    var body: some View {
        if let product = Product.find(line.productID) {
            HStack(spacing: 12) {
                ProductBadge(symbol: product.symbol, size: 40)
                VStack(alignment: .leading, spacing: 2) {
                    Text(product.name)
                        .font(.body.weight(.semibold))
                    Text(line.size)
                        .font(.subheadline)
                        .foregroundStyle(Theme.muted)
                }
                Spacer(minLength: 0)
                Stepper(value: Binding(get: { line.quantity },
                                       set: { store.setQuantity($0, for: line.id) }),
                        in: 0...99) {
                    Text("\(line.quantity)")
                        .font(.headline)
                        .monospacedDigit()
                }
                .fixedSize()
            }
        }
    }
}
