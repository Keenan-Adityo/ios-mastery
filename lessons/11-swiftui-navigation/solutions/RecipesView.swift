import SwiftUI

struct Recipe: Identifiable, Hashable {
    let id: String
    let name: String
    var relatedIDs: [String] = []

    static let all = [
        Recipe(id: "pasta", name: "Pasta", relatedIDs: ["sauce"]),
        Recipe(id: "sauce", name: "Tomato sauce", relatedIDs: ["pasta", "soup"]),
        Recipe(id: "soup", name: "Tomato soup", relatedIDs: ["sauce"]),
    ]

    var related: [Recipe] { Self.all.filter { relatedIDs.contains($0.id) } }
}

struct RecipesView: View {
    @State private var path: [Recipe] = []
    @State private var noteRecipe: Recipe?

    var body: some View {
        NavigationStack(path: $path) {
            List(Recipe.all) { recipe in
                NavigationLink(recipe.name, value: recipe)
            }
            .navigationTitle("Recipes")
            .navigationDestination(for: Recipe.self) { recipe in
                RecipeView(
                    recipe: recipe,
                    onShowNote: { noteRecipe = recipe },
                    onBackToStart: { path = [] }
                )
            }
            .toolbar {
                Button("Surprise me") { open(["pasta", "sauce"]) }
            }
        }
        // On the stack, so it works from every pushed screen.
        .sheet(item: $noteRecipe) { NoteView(recipe: $0) }
        .onOpenURL { url in
            // recipes://pasta/sauce has host "pasta" and path "/sauce".
            let ids = [url.host()].compactMap { $0 } + url.pathComponents.filter { $0 != "/" }
            open(ids)
        }
    }

    private func open(_ ids: [String]) {
        path = ids.compactMap { id in Recipe.all.first { $0.id == id } }
    }
}

struct RecipeView: View {
    let recipe: Recipe
    let onShowNote: () -> Void
    let onBackToStart: () -> Void

    var body: some View {
        List {
            Section("Related") {
                ForEach(recipe.related) { related in
                    NavigationLink(related.name, value: related)
                }
            }
            Button("Back to all recipes", action: onBackToStart)
        }
        .navigationTitle(recipe.name)
        .toolbar { Button("Note", systemImage: "note.text", action: onShowNote) }
    }
}

struct NoteView: View {
    let recipe: Recipe
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Text("Notes for \(recipe.name)")
                .navigationTitle("Note")
                .toolbar { Button("Done") { dismiss() } }
        }
    }
}

#Preview {
    RecipesView()
}
