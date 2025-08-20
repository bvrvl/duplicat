import SwiftUI

struct ContentView: View {
    // @State is a special type of variable for UI.
    // When its value changes, the UI will automatically update.
    @State private var selectedFolderPath: String = "No folder selected"

    var body: some View {
        // VStack arranges things vertically.
        VStack {
            Text("DupliCat")
                .font(.largeTitle)
                .padding()

            // This Text view will now update automatically!
            Text(selectedFolderPath)
                .padding()

            Button("Select Folder to Scan") {
                // Call our new function when the button is tapped.
                self.selectFolder()
            }
            .padding()

            // This is a placeholder for our future list of duplicates.
            List {
                Text("Duplicate files will appear here.")
            }
        }
        .padding()
    }

    // This function shows the system's folder picker.
    private func selectFolder() {
        let openPanel = NSOpenPanel()
        openPanel.prompt = "Select Folder"
        openPanel.allowsMultipleSelection = false
        openPanel.canChooseDirectories = true // We want to select a folder
        openPanel.canChooseFiles = false     // Not a file

        // If the user clicks "Select Folder"
        if openPanel.runModal() == .OK {
            // Get the URL of the selected folder
            if let folderURL = openPanel.url {
                // Update our @State variable with the folder's path.
                // The UI will update automatically to show the new path.
                self.selectedFolderPath = folderURL.path
            }
        }
    }
}

#Preview {
    ContentView()
}
