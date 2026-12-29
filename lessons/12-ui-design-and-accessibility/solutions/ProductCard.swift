import SwiftUI

struct Product {
    let name: String
    let price: String
    let rating: Int
    let isInStock: Bool
}

struct ProductCard: View {
    let product: Product
    @State private var isFavourite = false
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        // Side by side leaves too little width for text at the largest sizes.
        let layout = typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 12))
            : AnyLayout(HStackLayout(alignment: .top, spacing: 12))

        layout {
            details
                .frame(maxWidth: .infinity, alignment: .leading)
            favouriteButton
        }
        .padding()
        .background(Color(.secondarySystemBackground))
    }

    private var details: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(product.name)
                .font(.body)
            rating
            Text(product.price)
                .font(.subheadline)
            // The words and the icon carry the meaning. Colour only supports it.
            Label(
                product.isInStock ? "In stock" : "Out of stock",
                systemImage: product.isInStock ? "checkmark.circle" : "xmark.circle"
            )
            .font(.subheadline)
            .foregroundStyle(product.isInStock ? Color.primary : Color.secondary)
        }
        .accessibilityElement(children: .combine)
    }

    private var rating: some View {
        HStack(spacing: 2) {
            ForEach(1...5, id: \.self) { star in
                Image(systemName: star <= product.rating ? "star.fill" : "star")
            }
        }
        .font(.caption)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Rated \(product.rating) out of 5")
    }

    private var favouriteButton: some View {
        Button {
            isFavourite.toggle()
        } label: {
            Image(systemName: isFavourite ? "heart.fill" : "heart")
                .frame(minWidth: 44, minHeight: 44)
                .contentShape(.rect)
        }
        .accessibilityLabel("Favourite")
        .accessibilityAddTraits(isFavourite ? .isSelected : [])
    }
}

private let sample = Product(
    name: "Noise-cancelling wireless headphones", price: "$199", rating: 4, isInStock: false
)

#Preview("Default") {
    ProductCard(product: sample)
}

#Preview("Largest text") {
    ScrollView {
        ProductCard(product: sample)
    }
    .dynamicTypeSize(.accessibility5)
}

#Preview("Dark") {
    ProductCard(product: sample)
        .preferredColorScheme(.dark)
}
