# Answers

1. Horizontal position, vertical position and size (width and height). Intrinsic content size can supply the last one.
2. Hugging resists being stretched. Compression resistance resists being squeezed.
3. Push to go deeper into content. Present for a self-contained task that ends with done or cancel.
4. The view hierarchy already owns the view, so the outlet doesn't need to. The `!` is there because outlets are connected after `init`, when the view loads. A strong outlet also works.
