# Answers

1. `viewWillAppear`, each time the screen is about to show. `viewDidLoad` runs once per view load.
2. Layout has not happened yet. Use `viewIsAppearing` or `viewDidLayoutSubviews` when you need sizes.
3. Showing leftovers from the previous row, such as an old image.
4. `addChild(child)`, `view.addSubview(child.view)`, `child.didMove(toParent: self)`.
