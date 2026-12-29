import Observation
import SwiftUI

struct ShoppingItem: Identifiable {
    let id = UUID()
    var name: String
    var isDone = false
}

@Observable
final class ShoppingList {
    var items = [ShoppingItem(name: "Milk"), ShoppingItem(name: "Bread")]

    var remaining: Int {
        // TODO 1: count the items that are not done
        0
    }

    func add(_ name: String) {
        // TODO 2: ignore blank names
    }
}

struct ShoppingListView: View {
    // TODO 3: this view owns the model. Which wrapper keeps it alive between updates?
    let list = ShoppingList()
    // TODO 4: add state for the text being typed

    var body: some View {
        List {
            Section {
                // TODO 5: a TextField and an Add button, disabled when the text is blank
                Text("New item goes here")
            }
            Section("\(list.remaining) left") {
                // TODO 6: iterate over bindings with ForEach($list.items), and support onDelete
                ForEach(list.items) { item in
                    ItemRow(item: item)
                }
            }
        }
    }
}

struct ItemRow: View {
    // TODO 7: let this row edit the item it is given
    let item: ShoppingItem

    var body: some View {
        HStack {
            // TODO 8: make this a button that toggles isDone
            Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
            Text(item.name)
                .strikethrough(item.isDone)
        }
    }
}

#Preview {
    ShoppingListView()
}
