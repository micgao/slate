import SwiftUI

@main
struct SlateApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    private let items = LinkList.load()

    var body: some View {
        NavigationStack {
            List(items) { item in
                if let url = URL(string: item.url) {
                    Link(item.name, destination: url)
                        .foregroundStyle(.primary)
                }
            }
            .navigationTitle("Slate")
            .safeAreaInset(edge: .bottom) {
                Text("The same list lives on your home screen as the Slate widget.\nTo change it, edit links.json in the slate repo and push — a new build lands in Releases.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
            }
        }
    }
}
