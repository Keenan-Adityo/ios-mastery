# Answers

1. A view controller that also does networking, formatting and navigation. MVC doesn't require that. It just gives no advice about where else to put things.
2. A presenter calls methods on the view ("show this"). A view model doesn't know the view. It exposes state that the view observes.
3. Navigation. Screens no longer create and push each other, so they can be reused in other flows.
4. Dependencies are passed in, and logic is separate from the UI.
