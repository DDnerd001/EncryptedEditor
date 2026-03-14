//
//  testDemo.swift
//  EncryptedEditor
//
//  Created by DD on 14/03/2026.
//

import DefaultBackend
import Foundation
import SwiftCrossUI




@main
struct WindowingApp: App {
    //@State var isAlertSceneShown = false
    @State var controller = DocumentController()
    
    

    var windowHead:String{
        if let url = controller.currentURL {
            return url.lastPathComponent
        } else {
            return "Untitled Document"
        }
    }
    
    var body: some Scene {
        WindowGroup(windowHead) {
            
                VStack {
                    HStack{
                        Text("Key: ")
                        TextField(text: controller.$key)
                    }
                    
                    FileDialog(controller: $controller)

                    Divider()
                    EditorView(controller: $controller)
                }
                .padding(20)
            
        }
        .defaultSize(width: 500, height: 500)
        .commands {
            CommandMenu("Demo menu") {
                Button("Menu item") {}

                Divider()

                Menu("Submenu") {
                    Button("New") {}
                    Button("Open") {}
                }
            }
        }
        
        //AlertScene("Alert scene", isPresented: $isAlertSceneShown) {}

        
    }
}
