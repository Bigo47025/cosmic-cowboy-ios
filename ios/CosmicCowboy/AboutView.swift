import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Image("Logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                        .accessibilityLabel("Cosmic Cowboy logo")

                    InfoCard(title: "Cosmic Cowboy") {
                        Text("A small homestead-goods brand from Greater Cincinnati. Jarred dry mixes for the kitchen, plus laundry and simmer-pot blends for around the house.")
                    }
                    InfoCard(title: "Jar sizes") {
                        Text("Kitchen mixes are typically packed in 8 oz, 32 oz and 64 oz jars.")
                    }
                    InfoCard(title: "Pickup") {
                        Label("Pickup in Greendale, Indiana.", systemImage: "mappin.and.ellipse")
                    }
                    InfoCard(title: "Using the app") {
                        VStack(alignment: .leading, spacing: 6) {
                            Label("Browse and search every mix.", systemImage: "magnifyingglass")
                            Label("Tap the heart to save favorites.", systemImage: "heart")
                            Label("Build an order and share it as a note.", systemImage: "square.and.arrow.up")
                            Label("No payments happen in the app.", systemImage: "creditcard.trianglebadge.exclamationmark")
                        }
                    }
                    Text("Brand marks belong to Cosmic Cowboy. Favorites and orders stay on this iPhone.")
                        .font(.footnote)
                        .foregroundStyle(Theme.muted)
                        .multilineTextAlignment(.center)
                }
                .padding(16)
            }
            .background(Theme.background)
            .navigationTitle("About")
        }
    }
}
