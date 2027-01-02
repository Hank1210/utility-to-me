import AppKit
import UtilityCore
import SwiftUI

struct StartView: View {
    @AppStorage("alwaysBundled") private var alwaysBundled = false
    @State private var copies: [String: ToolCopy] = [:]
    @State private var errorText: String?

    var body: some View {
        StartContent(copies: copies, open: open)
            .onAppear(perform: refresh)
            .onChange(of: alwaysBundled) { refresh() }
            .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in refresh() }
            .alert(loc("Das Werkzeug ließ sich nicht öffnen", "The tool could not be opened"),
                   isPresented: Binding(get: { errorText != nil }, set: { if !$0 { errorText = nil } })) {
                Button("OK") {}
            } message: { Text(errorText ?? "") }
    }

    private func refresh() {
        for tool in Tool.all { copies[tool.id] = Launcher.choice(for: tool, alwaysBundled: alwaysBundled) }
    }

    private func open(_ tool: Tool) {
        Task {
            do { try await Launcher.open(tool, alwaysBundled: alwaysBundled) }
            catch { errorText = error.localizedDescription }
        }
    }
}

/// Nur Darstellung, damit der Test sie ohne installierte Apps zeichnen kann.
struct StartContent: View {
    let copies: [String: ToolCopy]
    let open: (Tool) -> Void
    private let columns = 3

    var body: some View {
        VStack(spacing: 28) {
            Text(loc("Was möchten Sie tun?", "What would you like to do?")).font(.title2.weight(.semibold))
            // Feste Zeilen statt LazyVGrid: Dort finden Bedienhilfen wie VoiceOver die Knöpfe nicht zuverlässig.
            // Eine unvollständige letzte Zeile steht mittig.
            VStack(spacing: 12) {
                ForEach(Array(stride(from: 0, to: Tool.all.count, by: columns)), id: \.self) { row in
                    HStack(spacing: 20) {
                        ForEach(row..<min(row + columns, Tool.all.count), id: \.self) { index in
                            let tool = Tool.all[index]
                            ToolButton(tool: tool, copy: copies[tool.id]) { open(tool) }
                                .keyboardShortcut(KeyEquivalent(Character("\(index + 1)")), modifiers: .command)
                        }
                    }
                }
            }
        }
        .padding(36)
        .fixedSize()
        .background(Color(nsColor: .windowBackgroundColor))
    }
}

private struct ToolButton: View {
    let tool: Tool
    let copy: ToolCopy?
    let action: () -> Void
    @State private var hovering = false

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                icon.frame(width: 96, height: 96)
                Text(tool.name).font(.headline)
                Text(loc(tool.summaryDE, tool.summaryEN))
                    .font(.callout).foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .frame(height: 36, alignment: .top)
                Text(status).font(.caption).foregroundStyle(.secondary)
            }
            .frame(width: 190)
            .padding(12)
            .background(hovering ? Color.primary.opacity(0.07) : .clear, in: RoundedRectangle(cornerRadius: 10))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(copy == nil)
        .onHover { hovering = $0 }
        .accessibilityLabel(tool.name)
        .accessibilityHint(loc(tool.summaryDE, tool.summaryEN))
    }

    @ViewBuilder private var icon: some View {
        if let copy {
            Image(nsImage: NSWorkspace.shared.icon(forFile: copy.url.path)).resizable()
        } else {
            Image(systemName: "app.dashed").resizable().scaledToFit().foregroundStyle(.secondary)
        }
    }

    /// Zeigt, welche Kopie startet.
    private var status: String {
        guard let copy else { return loc("Nicht gefunden", "Not found") }
        return "\(copy.version) · " + (copy.origin == .bundled ? loc("enthalten", "included") : loc("einzeln installiert", "installed separately"))
    }
}
