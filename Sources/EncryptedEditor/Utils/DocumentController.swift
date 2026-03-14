//
//  DocumentController.swift
//  EncryptedEditor
//
//  Created by DD on 14/03/2026.
//

import SwiftCrossUI
import Foundation
import CryptoKit

enum EditorError:Error{
    case FileNotFound
}


class DocumentController:SwiftCrossUI.ObservableObject {

    @SwiftCrossUI.Published
    var document = EncryptedTextDocument()
    @SwiftCrossUI.Published
    var currentURL: URL?
    
    @SwiftCrossUI.Published
    var key: String = "Hello world"
    
    var empty:Bool{
        return currentURL == nil
    }
    
    

    func newDocument() {
        document = EncryptedTextDocument()
        currentURL = nil
    }

    func openDocument(url: URL)throws {
        document = try EncryptedTextDocument(fileURL: url, key: key)
        currentURL = url
        
    }

    func saveDocument() throws {
        guard let url = currentURL else { throw EditorError.FileNotFound }

        try document.save(to: url, key: key)
        
    }
    
    func saveNewDocument(_ at:URL) throws {

        try document.save(to: at, key: key)
        currentURL = at
        
    }

    func saveDocumentAs(_ asUrl: URL) throws {
        try document.save(to: asUrl, key: key)
        
    }
}
