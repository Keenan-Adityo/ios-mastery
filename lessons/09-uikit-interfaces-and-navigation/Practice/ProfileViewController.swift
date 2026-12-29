import UIKit

final class ProfileViewController: UIViewController {
    private var name = "Ada Lovelace"
    private let avatar = UIImageView(image: UIImage(systemName: "person.crop.circle.fill"))
    private let nameLabel = UILabel()
    private let bioLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profile"
        view.backgroundColor = .systemBackground
        nameLabel.font = .preferredFont(forTextStyle: .title2)
        nameLabel.text = name
        bioLabel.font = .preferredFont(forTextStyle: .body)
        bioLabel.text = "Mathematician who wrote what is often called the first computer program."

        // TODO 1: let bioLabel use as many lines as it needs.
        // TODO 2: put name and bio in a vertical stack, and that beside the avatar in a horizontal one.
        // TODO 3: pin the outer stack to the safe area (top) and the layout margins (sides).
        // TODO 4: fix the avatar's size.
        // TODO 5: add an Edit bar button that calls edit().
    }

    private func edit() {
        // TODO 6: create an EditNameViewController with the current name.
        //         On save, update the name and the label.
        //         Present it inside a UINavigationController so it has a bar.
    }
}

final class EditNameViewController: UIViewController {
    private let field = UITextField()
    private let onSave: (String) -> Void

    init(name: String, onSave: @escaping (String) -> Void) {
        self.onSave = onSave
        super.init(nibName: nil, bundle: nil)
        field.text = name
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("Created in code only") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Edit name"
        view.backgroundColor = .systemBackground
        // TODO 7: lay out the text field.
        // TODO 8: add Cancel (left) and Save (right). Who should dismiss the sheet?
    }
}

#Preview {
    UINavigationController(rootViewController: ProfileViewController())
}
