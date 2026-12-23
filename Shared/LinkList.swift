import Foundation

/// One row of the launcher list: a display name and the URL that opens the app.
/// Apps without a URL scheme can be reached through a Shortcut instead:
/// use "shortcuts://run-shortcut?name=<ShortcutName>".
struct LinkItem: Codable, Identifiable {
    var id: String { name }
    let name: String
    let url: String
}

enum LinkList {
    /// Reads links.json, which is bundled as a resource in both the app
    /// and the widget extension, so Bundle.main finds it in either process.
    static func load() -> [LinkItem] {
        guard let file = Bundle.main.url(forResource: "links", withExtension: "json"),
              let data = try? Data(contentsOf: file),
              let items = try? JSONDecoder().decode([LinkItem].self, from: data)
        else { return [] }
        return items
    }
}
