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
    // TODO 1: hold the navigation path as state ([Recipe] is enough here)
    // TODO 2: hold the recipe whose note is open, as an optional

    var body: some View {
        // TODO 3: bind the stack to the path
        NavigationStack {
            List(Recipe.all) { recipe in
                // TODO 4: make this a value-based NavigationLink
                Text(recipe.name)
            }
            .navigationTitle("Recipes")
            // TODO 5: add navigationDestination(for:) that shows RecipeView
            // TODO 6: add a "Surprise me" toolbar button that sets the whole path
            // TODO 7: add sheet(item:) that shows NoteView
        }
    }
}

struct RecipeView: View {
    let recipe: Recipe
    let onShowNote: () -> Void
    let onBackToStart: () -> Void

    var body: some View {
        List {
            Section("Related") {
                // TODO 8: link to each related recipe
            }
            Button("Back to all recipes", action: onBackToStart)
        }
        .navigationTitle(recipe.name)
        .toolbar { Button("Note", systemImage: "note.text", action: onShowNote) }
    }
}

struct NoteView: View {
    let recipe: Recipe
    // TODO 9: get the dismiss action from the environment

    var body: some View {
        NavigationStack {
            Text("Notes for \(recipe.name)")
                .navigationTitle("Note")
            // TODO 10: add a Done button
        }
    }
}

#Preview {
    RecipesView()
}
