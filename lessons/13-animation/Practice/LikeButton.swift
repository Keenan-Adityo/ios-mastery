import SwiftUI

struct LikeButton: View {
    @State private var isLiked = false
    // TODO 1: read accessibilityReduceMotion from the environment

    var body: some View {
        Button {
            isLiked.toggle()
        } label: {
            Image(systemName: isLiked ? "heart.fill" : "heart")
                .font(.largeTitle)
                .foregroundStyle(isLiked ? .red : .secondary)
            // TODO 2: scale up and settle when isLiked becomes true.
            //         Try keyframeAnimator(initialValue:trigger:) or phaseAnimator.
        }
        .accessibilityLabel("Like")
        .accessibilityAddTraits(isLiked ? .isSelected : [])
    }
}

#Preview {
    LikeButton()
}
