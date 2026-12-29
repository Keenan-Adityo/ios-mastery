import UIKit

struct Contact: Identifiable {
    let id: Int
    let name: String
    var isStarred = false
}

final class ContactsViewController: UIViewController {
    private var contacts = (1...50).map { Contact(id: $0, name: "Contact \($0)") }
    private var collectionView: UICollectionView!
    private var dataSource: UICollectionViewDiffableDataSource<Int, Contact.ID>!

    override func viewDidLoad() {
        super.viewDidLoad()
        print("viewDidLoad", view.bounds.size)
        view.backgroundColor = .systemBackground

        let layout = UICollectionViewCompositionalLayout.list(using: .init(appearance: .plain))
        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.delegate = self
        view.addSubview(collectionView)

        // [weak self]: self owns the data source, which owns this closure.
        let registration = UICollectionView.CellRegistration<UICollectionViewListCell, Contact.ID> { [weak self] cell, _, id in
            guard let contact = self?.contacts.first(where: { $0.id == id }) else { return }
            var content = cell.defaultContentConfiguration()
            content.text = contact.name
            cell.contentConfiguration = content
            // Always assign, also when empty. A reused cell may still have a star.
            cell.accessories = contact.isStarred ? [Self.starAccessory()] : []
        }

        dataSource = UICollectionViewDiffableDataSource(collectionView: collectionView) { collectionView, indexPath, id in
            collectionView.dequeueConfiguredReusableCell(using: registration, for: indexPath, item: id)
        }

        var snapshot = NSDiffableDataSourceSnapshot<Int, Contact.ID>()
        snapshot.appendSections([0])
        snapshot.appendItems(contacts.map(\.id))
        dataSource.apply(snapshot, animatingDifferences: false)
        updateTitle()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("viewWillAppear", view.bounds.size)
    }

    override func viewIsAppearing(_ animated: Bool) {
        super.viewIsAppearing(animated)
        print("viewIsAppearing", view.bounds.size)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("viewDidAppear", view.bounds.size)
    }

    private static func starAccessory() -> UICellAccessory {
        let star = UIImageView(image: UIImage(systemName: "star.fill"))
        star.tintColor = .systemYellow
        return .customView(configuration: .init(customView: star, placement: .trailing()))
    }

    private func toggleStar(for id: Contact.ID) {
        guard let index = contacts.firstIndex(where: { $0.id == id }) else { return }
        contacts[index].isStarred.toggle()
        var snapshot = dataSource.snapshot()
        snapshot.reconfigureItems([id])
        dataSource.apply(snapshot)
        updateTitle()
    }

    private func updateTitle() {
        title = "Contacts (\(contacts.count(where: \.isStarred)) starred)"
    }
}

extension ContactsViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        guard let id = dataSource.itemIdentifier(for: indexPath) else { return }
        toggleStar(for: id)
    }
}

#Preview {
    UINavigationController(rootViewController: ContactsViewController())
}
