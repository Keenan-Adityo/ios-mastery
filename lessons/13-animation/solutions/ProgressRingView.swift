import UIKit

final class ProgressRingView: UIView {
    private let ring = CAShapeLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        ring.fillColor = nil
        ring.strokeColor = UIColor.systemBlue.cgColor
        ring.lineWidth = 12
        ring.lineCap = .round
        ring.strokeEnd = 0
        layer.addSublayer(ring)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("Created in code only") }

    override func layoutSubviews() {
        super.layoutSubviews()
        ring.frame = bounds
        // Half the line is drawn outside the path, so inset by that much.
        let radius = (min(bounds.width, bounds.height) - ring.lineWidth) / 2
        ring.path = UIBezierPath(
            arcCenter: CGPoint(x: bounds.midX, y: bounds.midY),
            radius: max(0, radius),
            startAngle: -.pi / 2,
            endAngle: 1.5 * .pi,
            clockwise: true
        ).cgPath
    }

    func setProgress(_ progress: CGFloat) {
        let animation = CABasicAnimation(keyPath: "strokeEnd")
        // The presentation layer is what is on screen now, also halfway through an animation.
        animation.fromValue = ring.presentation()?.strokeEnd ?? ring.strokeEnd
        animation.toValue = progress
        animation.duration = 0.6
        animation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        ring.strokeEnd = progress
        // The same key replaces the running animation.
        ring.add(animation, forKey: "progress")
    }
}

#Preview {
    let ring = ProgressRingView()
    let button = UIButton(configuration: .filled())
    button.setTitle("Random", for: .normal)
    button.addAction(UIAction { _ in ring.setProgress(.random(in: 0...1)) }, for: .touchUpInside)

    let stack = UIStackView(arrangedSubviews: [ring, button])
    stack.axis = .vertical
    stack.spacing = 24
    ring.widthAnchor.constraint(equalToConstant: 160).isActive = true
    ring.heightAnchor.constraint(equalToConstant: 160).isActive = true
    return stack
}
