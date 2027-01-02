/// Ein Werkzeug der Familie. Neue Werkzeuge: hier und in Support/tools.txt eintragen.
public struct Tool: Identifiable, Sendable {
    public let id: String // Bundle-ID
    public let name: String
    public let summaryDE: String
    public let summaryEN: String

    public var bundleFileName: String { name + ".app" }

    public static let all: [Tool] = [
        Tool(id: "io.github.papertome.app", name: "Paper to me",
             summaryDE: "Papier scannen und als PDF ablegen",
             summaryEN: "Scan paper and file it as PDF"),
        Tool(id: "io.github.pdftome.app", name: "PDF to me",
             summaryDE: "PDFs bearbeiten, ordnen und zusammenfügen",
             summaryEN: "Edit, arrange and merge PDFs"),
        Tool(id: "io.github.pictome.app", name: "Pic to me",
             summaryDE: "Bilder zuschneiden, skalieren und umbenennen",
             summaryEN: "Crop, resize and rename images"),
        Tool(id: "io.github.convtome.app", name: "Conv to me",
             summaryDE: "Dateien in andere Formate umwandeln",
             summaryEN: "Convert files to other formats"),
        Tool(id: "io.github.mdtome.app", name: "MD to me",
             summaryDE: "Dateien in Markdown umwandeln, Markdown in Word",
             summaryEN: "Turn files into Markdown and Markdown into Word"),
    ]
}
