//
//  DocumentPicker.swift
//  SwiftTouch
//
//  Created by Vernon Stinebaker on 8/1/25.
//

import SwiftUI
import UniformTypeIdentifiers

/// Wraps `UIDocumentPickerViewController` so the user can choose a file from
/// iCloud Drive. The picked URL is handed back to `ContentView`, which uses it
/// to update the file's modification date.
struct DocumentPicker: UIViewControllerRepresentable {
    @Binding var selectedURL: URL?

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.item])
        picker.allowsMultipleSelection = false
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(selectedURL: $selectedURL)
    }

    final class Coordinator: NSObject, UIDocumentPickerDelegate {
        @Binding var selectedURL: URL?

        init(selectedURL: Binding<URL?>) {
            _selectedURL = selectedURL
        }

        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard let url = urls.first else { return }
            selectedURL = url
        }
    }
}
