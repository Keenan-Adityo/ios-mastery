import SwiftUI

struct LikeButton: View {
    @State private var isLiked = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Button {
            isLiked.toggle()
        } label: {
            Image(systemName: isLiked ? "heart.fill" : "heart")
                .font(.largeTitle)
                .foregroundStyle(isLiked ? .red : .secondary)
                .keyframeAnimator(initialValue: 1.0, trigger: isLiked) { heart, scale in
                    heart.scaleEffect(scale)
                } keyframes: { _ in
                    // The trigger also fires on unlike, so aim for 1 (no movement) in that case.
                    SpringKeyframe(isLiked && !reduceMotion ? 1.4 : 1, duration: 0.15)
                    SpringKeyframe(1, duration: 0.35, spring: .bouncy)
                }
        }
        .accessibilityLabel("Like")
        .accessibilityAddTraits(isLiked ? .isSelected : [])
    }
}

#Preview {
    LikeButton()
}
