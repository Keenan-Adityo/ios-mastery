# Answers

1. The model layer holds the values you set. The presentation layer holds what is on screen at this moment during an animation.
2. The animation only changes the presentation layer. When it is removed, the unchanged model value shows again. Set the model value too.
3. `withAnimation` animates everything affected by one state change. `.animation(_:value:)` is attached to one view and runs whenever that value changes.
4. For complex artwork that a designer exports. Not for simple movement.
