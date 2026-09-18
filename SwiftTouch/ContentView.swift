import SwiftUI

struct ContentView: View {
    @State private var selectedURL: URL?
    @State private var newDate = Date()
    @State private var statusMessage = ""
    @State private var isShowingPicker = false

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // MARK: File Information
                if let url = selectedURL {
                    VStack {
                        Image(systemName: "doc.fill")
                            .font(.largeTitle)
                            .foregroundColor(.accentColor)
                        Text(url.lastPathComponent)
                            .font(.headline)
                            .padding(.top, 4)
                        Text("Ready to update.")
                             .font(.subheadline)
                             .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(12)
                } else {
                     Text("Select a file from iCloud Drive to begin.")
                        .foregroundColor(.secondary)
                }

                // MARK: Action Buttons
                Button("Select File") {
                    isShowingPicker = true
                }
                .padding()
                .background(Color.accentColor)
                .foregroundColor(.white)
                .cornerRadius(10)


                if selectedURL != nil {
                    // MARK: Date Picker
                    DatePicker(
                        "New Modification Date",
                        selection: $newDate,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                    .padding(.horizontal)

                    // MARK: Update Button
                    Button("Update Timestamp") {
                        updateFileModificationDate()
                    }
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }

                // MARK: Status Message
                if !statusMessage.isEmpty {
                    Text(statusMessage)
                        .font(.footnote)
                        .foregroundColor(statusMessage.contains("Error") ? .red : .green)
                        .padding()
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Date Changer")
            .sheet(isPresented: $isShowingPicker) {
                DocumentPicker(selectedURL: $selectedURL)
            }
        }
    }

    private func updateFileModificationDate() {
        guard let url = selectedURL else {
            statusMessage = "Error: No file selected."
            return
        }

        // Must secure access to the file url from the document picker
        let isSecured = url.startAccessingSecurityScopedResource()
        defer {
            if isSecured {
                url.stopAccessingSecurityScopedResource()
            }
        }

        do {
            let attributes: [FileAttributeKey: Any] = [
                .modificationDate: newDate
            ]
            try FileManager.default.setAttributes(attributes, ofItemAtPath: url.path)
            statusMessage = "✅ Success! Timestamp updated."
        } catch {
            statusMessage = "❌ Error: \(error.localizedDescription)"
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
