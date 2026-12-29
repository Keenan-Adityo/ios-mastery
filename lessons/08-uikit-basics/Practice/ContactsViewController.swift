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
        view.addSubview(collectionView)

        // TODO 1: create a CellRegistration<UICollectionViewListCell, Contact.ID>.
        //         Show the name, and a star accessory (.customView) when the contact is starred.
        // TODO 2: create the data source and apply a snapshot with every contact id.
        // TODO 3: become the collection view's delegate.
        updateTitle()
    }

    // TODO 4: override viewWillAppear, viewIsAppearing and viewDidAppear, and print the size in each.

    private func toggleStar(for id: Contact.ID) {
        // TODO 5: change the model, then use snapshot.reconfigureItems([id]) and apply it.
        // TODO 6: update the title.
    }

    private func updateTitle() {
        title = "Contacts"
    }
}

#Preview {
    UINavigationController(rootViewController: ContactsViewController())
}
