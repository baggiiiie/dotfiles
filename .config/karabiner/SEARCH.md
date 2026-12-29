Build the native search helper with `./build-search.sh` after changing `search-selection.swift`.

`quick-search.sh` searches DuckDuckGo. `chatgpt-search.sh` opens ChatGPT directly with the `prompt` parameter to prefill `"selected text" what does this mean`.

If a focused text field or text area reports a caret with no selection, the helper uses the original clipboard text. Otherwise it tries Command-C and waits up to 250 ms for a clipboard change. It prefers freshly copied text, then Accessibility text matching a nonempty selection range, then the original clipboard text.

The helper restores the previous clipboard unless another change occurred. Clipboard snapshots are limited to 1 MiB. Larger or unreadable clipboards skip Command-C.

The helper needs Accessibility permission through its launching app or its own executable. It runs only when triggered, with no background service. For a safe URL-format check, run `./search-selection chatgpt --print-url 'example text'`.
