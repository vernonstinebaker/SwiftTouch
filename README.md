# SwiftTouch

SwiftTouch is a small iOS app for changing a file's modification date. Pick a file with the system document picker, choose a new date and time, and tap **Update Timestamp** — the app writes the new modification date and shows a success or error message on screen. The in-app title is **Date Changer**.

## Features

- File selection through the system document picker (`UIDocumentPickerViewController`), including iCloud Drive
- Date and time picker for the new modification date
- Writes the modification date with `FileManager.setAttributes` and reports the result in a status message
- Security-scoped access to the picked file's URL
- Universal app for iPhone and iPad

## Requirements

- iOS 26.0 or later
- A recent Xcode with an iOS SDK to build from this repository

## Building

Open `SwiftTouch.xcodeproj` in Xcode, select the **SwiftTouch** scheme, and build for an iOS Simulator (iPhone 18 Pro works) or for a device. Simulator builds need no signing setup; for device builds, copy `Config/Local.xcconfig.example` to `Config/Local.xcconfig` (gitignored) and set your `DEVELOPMENT_TEAM`.

The project also contains unit and UI test targets; they currently hold only the Xcode template placeholder tests.

## Development

SwiftTouch was developed exclusively using Swift Playgrounds on the iPad. This repository also carries an Xcode project so the same sources can be built with `xcodebuild` on a Mac.

## Status

Personal project.

## License and support

This project is licensed under the MIT License (see LICENSE). The software is provided "as is", without warranty of any kind, including merchantability or fitness for a particular purpose. There is no guarantee of ongoing development, maintenance, or support.
