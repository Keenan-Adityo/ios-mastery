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

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(product.name)
                    .font(.system(size: 17))
                    .lineLimit(1)
                    .foregroundStyle(.black)
                HStack(spacing: 2) {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: star <= product.rating ? "star.fill" : "star")
                            .font(.system(size: 10))
                    }
                }
                HStack {
                    Text(product.price)
                        .font(.system(size: 15))
                    Circle()
                        .fill(product.isInStock ? .green : .red)
                        .frame(width: 8, height: 8)
                }
            }
            Spacer()
            Image(systemName: isFavourite ? "heart.fill" : "heart")
                .onTapGesture { isFavourite.toggle() }
        }
        .padding()
        .frame(height: 90)
        .background(.white)
    }
}

private let sample = Product(
    name: "Noise-cancelling wireless headphones", price: "$199", rating: 4, isInStock: false
)

#Preview("Default") {
    ProductCard(product: sample)
}

#Preview("Largest text") {
    ProductCard(product: sample)
        .dynamicTypeSize(.accessibility5)
}

#Preview("Dark") {
    ProductCard(product: sample)
        .preferredColorScheme(.dark)
}
