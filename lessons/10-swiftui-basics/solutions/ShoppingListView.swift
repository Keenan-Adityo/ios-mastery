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

    var remaining: Int { items.count { !$0.isDone } }

    func add(_ name: String) {
        let name = name.trimmingCharacters(in: .whitespaces)
        guard !name.isEmpty else { return }
        items.append(ShoppingItem(name: name))
    }
}

struct ShoppingListView: View {
    @State private var list = ShoppingList()
    @State private var newName = ""

    private var isBlank: Bool {
        newName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        List {
            Section {
                HStack {
                    TextField("New item", text: $newName)
                        .onSubmit(add)
                    Button("Add", action: add)
                        .disabled(isBlank)
                }
            }
            Section("\(list.remaining) left") {
                ForEach($list.items) { $item in
                    ItemRow(item: $item)
                }
                .onDelete { list.items.remove(atOffsets: $0) }
            }
        }
    }

    private func add() {
        list.add(newName)
        newName = ""
    }
}

struct ItemRow: View {
    @Binding var item: ShoppingItem

    var body: some View {
        HStack {
            Button {
                item.isDone.toggle()
            } label: {
                Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
            }
            // Without this, a tap anywhere in the List row triggers the button.
            .buttonStyle(.borderless)
            .accessibilityLabel(item.isDone ? "Mark \(item.name) as not done" : "Mark \(item.name) as done")
            Text(item.name)
                .strikethrough(item.isDone)
        }
    }
}

#Preview {
    ShoppingListView()
}
