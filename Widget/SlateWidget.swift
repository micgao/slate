import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SlateEntry {
        SlateEntry(date: Date(), items: LinkList.load())
    }

    func getSnapshot(in context: Context, completion: @escaping (SlateEntry) -> Void) {
        completion(SlateEntry(date: Date(), items: LinkList.load()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<SlateEntry>) -> Void) {
        let entry = SlateEntry(date: Date(), items: LinkList.load())
        completion(Timeline(entries: [entry], policy: .never))
    }
}

struct SlateEntry: TimelineEntry {
    let date: Date
    let items: [LinkItem]
}

struct SlateWidgetView: View {
    var entry: SlateEntry
    @Environment(\.widgetFamily) private var family

    private var limit: Int { family == .systemLarge ? 10 : 4 }

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            ForEach(entry.items.prefix(limit)) { item in
                if let url = URL(string: item.url) {
                    Link(destination: url) {
                        Text(item.name)
                            .font(.title3)
                            .foregroundStyle(.primary)
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .containerBackground(for: .widget) {
            Color(red: 0.05, green: 0.05, blue: 0.07)
        }
    }
}

@main
struct SlateWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "SlateWidget", provider: Provider()) { entry in
            SlateWidgetView(entry: entry)
        }
        .configurationDisplayName("Slate")
        .description("A quiet list of your apps.")
        .supportedFamilies([.systemMedium, .systemLarge])
    }
}
