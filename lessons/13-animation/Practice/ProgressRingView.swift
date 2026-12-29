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
        // TODO 1: give the ring a circular path that starts at the top and fits inside the bounds.
    }

    func setProgress(_ progress: CGFloat) {
        // TODO 2: animate strokeEnd.
        //         Where should fromValue come from if an animation is already running?
        ring.strokeEnd = progress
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
