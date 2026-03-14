//
//  ContentView.swift
//  EncryptedEditor
//
//  Created by DD on 14/03/2026.
//

import SwiftCrossUI

struct EditorView: View {

    @Binding var controller: DocumentController

    var body: some View {

        VStack {

            if let url = controller.currentURL {
                Text(url.lastPathComponent)
                    .font(.system(size: 14))
            } else {
                Text("Untitled Document")
                    .font(.system(size: 14))
            }

            TextEditor(text: $controller.document.text)
                .frame(maxWidth: .infinity, maxHeight: .infinity)

        }
        .padding()
    }
}
