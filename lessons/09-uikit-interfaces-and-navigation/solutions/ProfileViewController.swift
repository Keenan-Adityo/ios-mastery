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
        bioLabel.numberOfLines = 0

        let texts = UIStackView(arrangedSubviews: [nameLabel, bioLabel])
        texts.axis = .vertical
        texts.spacing = 4

        let header = UIStackView(arrangedSubviews: [avatar, texts])
        header.alignment = .top
        header.spacing = 16
        header.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(header)

        NSLayoutConstraint.activate([
            avatar.widthAnchor.constraint(equalToConstant: 80),
            avatar.heightAnchor.constraint(equalToConstant: 80),
            header.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            header.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            header.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            systemItem: .edit,
            primaryAction: UIAction { [weak self] _ in self?.edit() }
        )
    }

    private func edit() {
        let editor = EditNameViewController(name: name) { [weak self] newName in
            self?.name = newName
            self?.nameLabel.text = newName
        }
        present(UINavigationController(rootViewController: editor), animated: true)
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

        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(field)
        NSLayoutConstraint.activate([
            field.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            field.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            field.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        // This screen always appears as a sheet, so dismissing itself is simple and fine.
        // If it could also be pushed, let the presenting screen decide instead.
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            systemItem: .cancel,
            primaryAction: UIAction { [weak self] _ in self?.dismiss(animated: true) }
        )
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            systemItem: .save,
            primaryAction: UIAction { [weak self] _ in
                guard let self else { return }
                onSave(field.text ?? "")
                dismiss(animated: true)
            }
        )
    }
}

#Preview {
    UINavigationController(rootViewController: ProfileViewController())
}
