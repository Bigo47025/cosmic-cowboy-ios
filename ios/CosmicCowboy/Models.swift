import Foundation

enum ProductGroup: String, CaseIterable, Identifiable, Codable {
    case pantry
    case home

    var id: String { rawValue }

    var title: String {
        switch self {
        case .pantry: return "From the Pantry"
        case .home: return "Around the House"
        }
    }

    var shortTitle: String {
        switch self {
        case .pantry: return "Pantry"
        case .home: return "House"
        }
    }
}

struct Product: Identifiable, Hashable {
    let id: String
    let name: String
    let group: ProductGroup
    let symbol: String
    let tagline: String
    let summary: String
    let steps: [String]
    let tips: [String]

    /// Kitchen mixes come in three jar sizes. Household blends are listed as one jar.
    var sizes: [String] {
        group == .pantry ? ["8 oz", "32 oz", "64 oz"] : ["Jar"]
    }
}

extension Product {
    static func find(_ id: String) -> Product? {
        catalog.first { $0.id == id }
    }

    private static let laundrySteps = [
        "Add the scoop size from the jar label to the drum or dispenser.",
        "Add clothes and run your normal cycle."
    ]

    private static let simmerSteps = [
        "Add the blend to a small pot and cover with water.",
        "Bring to a simmer, then turn to low.",
        "Top up the water as it cooks down. Never leave it unattended."
    ]

    static let catalog: [Product] = [
        Product(id: "buttermilk-biscuit", name: "Buttermilk Biscuit", group: .pantry, symbol: "birthday.cake",
                tagline: "Flaky, tall, from-the-pantry biscuits.",
                summary: "A jarred biscuit mix for weekend breakfasts and weeknight sides. Keep a jar on the shelf and you are a few minutes from a pan of warm biscuits.",
                steps: ["Heat the oven as directed on the jar label.",
                        "Measure the mix into a bowl and cut in cold butter if the label calls for it.",
                        "Stir in the liquid from the label just until a shaggy dough forms.",
                        "Pat out, fold once or twice for layers, and cut.",
                        "Bake until tall and golden."],
                tips: ["Cold ingredients make taller biscuits.", "Pair with Country Gravy for biscuits and gravy."]),
        Product(id: "country-gravy", name: "Country Gravy", group: .pantry, symbol: "frying.pan",
                tagline: "Creamy, peppery country gravy.",
                summary: "A whisk-and-simmer gravy mix for biscuits, chicken fried steak, potatoes and breakfast plates.",
                steps: ["Measure the mix into a saucepan.",
                        "Whisk in the liquid from the jar label until smooth.",
                        "Bring to a gentle simmer over medium heat, whisking often.",
                        "Simmer until thickened. Add sausage drippings or crumbles if you like."],
                tips: ["Whisk constantly at first to keep it lump-free.", "Thin with a splash of milk if it sits."]),
        Product(id: "cornbread", name: "Cornbread", group: .pantry, symbol: "sun.max",
                tagline: "Golden skillet cornbread.",
                summary: "A cornbread mix for skillets, muffin tins and chili night.",
                steps: ["Heat the oven as directed on the jar label. A cast iron skillet works great.",
                        "Whisk the mix with the wet ingredients from the label.",
                        "Pour into a greased hot pan.",
                        "Bake until the top is golden and a toothpick comes out clean."],
                tips: ["Preheat the skillet for crispy edges.", "Fold in corn, jalapeños or cheese for a twist."]),
        Product(id: "buttermilk-pancake", name: "Buttermilk Pancake", group: .pantry, symbol: "square.stack.3d.up",
                tagline: "Fluffy diner-style pancakes.",
                summary: "A pancake mix for Saturday stacks, waffles and quick breakfasts.",
                steps: ["Whisk the mix with the wet ingredients from the jar label.",
                        "Let the batter rest a few minutes.",
                        "Pour onto a hot greased griddle.",
                        "Flip when bubbles form and the edges look set."],
                tips: ["A few lumps are fine. Overmixing makes them tough.", "Add blueberries or chocolate chips after pouring."]),
        Product(id: "cream-of-everything", name: "Cream of Everything", group: .pantry, symbol: "cup.and.saucer",
                tagline: "A pantry swap for canned cream soups.",
                summary: "A dry base you whisk into a creamy sauce for casseroles, skillet dinners and slow-cooker recipes.",
                steps: ["Whisk the mix into the liquid from the jar label in a saucepan.",
                        "Cook over medium heat, stirring, until thickened.",
                        "Use it anywhere a recipe calls for a can of cream soup."],
                tips: ["Season it up with garlic, onion or herbs.", "Great for green bean casserole."]),
        Product(id: "chicken-bouillon", name: "Chicken Bouillon", group: .pantry, symbol: "mug",
                tagline: "Savory broth from a spoonful.",
                summary: "A bouillon blend for soups, rice, gravies and anything that needs a savory boost.",
                steps: ["Stir the amount from the jar label into hot water.",
                        "Use as broth for soups, rice, noodles or sauces."],
                tips: ["Add a spoonful straight to rice water.", "Start light and taste. You can always add more."]),
        Product(id: "beef-bouillon", name: "Beef Bouillon", group: .pantry, symbol: "flame",
                tagline: "Rich beefy broth from a spoonful.",
                summary: "A bouillon blend for stews, gravies, French onion soup and pot roast.",
                steps: ["Stir the amount from the jar label into hot water.",
                        "Use as broth for stews, gravies and braises."],
                tips: ["Rub a little on roasts before searing.", "Start light and taste. You can always add more."]),
        Product(id: "clean-cowboy", name: "Clean Cowboy", group: .home, symbol: "washer",
                tagline: "Laundry powder and scent booster.",
                summary: "A fresh, classic-clean laundry powder and scent booster.",
                steps: laundrySteps,
                tips: ["Use a little extra scent booster for towels and bedding.", "Keep the lid tight so the powder stays dry."]),
        Product(id: "free-spirit-powder", name: "Free Spirit Laundry Powder", group: .home, symbol: "sparkles",
                tagline: "Easygoing everyday laundry powder.",
                summary: "An everyday laundry powder with the Free Spirit scent.",
                steps: laundrySteps,
                tips: ["Pair with Free Spirit fabric softener."]),
        Product(id: "free-spirit-softener", name: "Free Spirit Fabric Softener", group: .home, symbol: "cloud",
                tagline: "Soft, cozy laundry.",
                summary: "A fabric softener in the Free Spirit scent for soft, cozy loads.",
                steps: ["Add the amount from the jar label to the softener dispenser or rinse cycle.", "Dry as usual."],
                tips: ["Pair with Free Spirit laundry powder."]),
        Product(id: "moonlit-lavender", name: "Moonlit Lavender", group: .home, symbol: "moon.stars",
                tagline: "Laundry powder and scent booster.",
                summary: "A calming lavender laundry powder and scent booster for sheets and pajamas.",
                steps: laundrySteps,
                tips: ["Lovely on bedding."]),
        Product(id: "sage-and-linen", name: "Sage and Linen", group: .home, symbol: "leaf",
                tagline: "Laundry powder and scent booster.",
                summary: "A crisp, herbal sage and linen laundry powder and scent booster.",
                steps: laundrySteps,
                tips: ["Great for towels and kitchen linens."]),
        Product(id: "autumn-harvest", name: "Autumn Harvest Simmer Pot", group: .home, symbol: "tree",
                tagline: "Makes the whole house smell like fall.",
                summary: "A dried simmer-pot blend you warm on the stove to fill the house with a cozy fall scent.",
                steps: simmerSteps,
                tips: ["Not for eating. Simmer only.", "A small slow cooker on low works too."]),
        Product(id: "fireside", name: "Fireside Simmer Pot", group: .home, symbol: "flame.fill",
                tagline: "Warm, woodsy, by-the-fire scent.",
                summary: "A dried simmer-pot blend with a warm fireside scent for cold nights.",
                steps: simmerSteps,
                tips: ["Not for eating. Simmer only."])
    ]
}
