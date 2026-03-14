//
//  FileSelection.swift
//  EncryptedEditor
//
//  Created by DD on 14/03/2026.
//

import SwiftCrossUI
import Foundation
import DefaultBackend

@available(tvOS, unavailable)
struct FileDialog: View {
    @Binding var controller:DocumentController
    @State var saveDestination: URL? = nil

    @Environment(\.chooseFile) var chooseFile
    @Environment(\.chooseFileSaveDestination) var chooseFileSaveDestination
    @Environment(\.presentAlert) var presentAlert

    var body: some View {
        Text("File dialog")
            .font(.system(size: 18))

        if let selectedFile = controller.currentURL {
            Text("Selected file: \(selectedFile.path)")
        } else {
            Text("No file selected")
        }

        /*if let saveDestination {
            Text("Save destination: \(saveDestination.path)")
        }*/

        HStack {
            Button("New") {
                controller.newDocument()
            }
            Button("Open") {
                Task {
                    guard let file = await chooseFile(
                        title: "Open Encrypted Document",
                        showHiddenFiles: true,
                        allowSelectingFiles: true
                    ) else {
                        return
                    }
                    do{
                        try controller.openDocument(url: file)
                    }catch{
                        await presentAlert(error.localizedDescription) {}
                    }
                }
            }

            Button("Save") {
                Task{
                    do{
                        if controller.currentURL == nil{
                            guard let file = await chooseFileSaveDestination() else {
                                return
                            }
                            //saveDestination = file
                            try controller.saveNewDocument(file)
                        }else{
                            try controller.saveDocument()
                        }
                    }catch{
                        await presentAlert(error.localizedDescription) {}
                    }
                    
                }
            }
            Button("Save As") {
                Task{
                    do{
                        guard let file = await chooseFileSaveDestination() else {
                            return
                        }
                        try controller.saveDocumentAs(file)
                    }catch{
                        await presentAlert(error.localizedDescription) {}
                    }
                    
                    
                }
            }
            
        }
    }
}
