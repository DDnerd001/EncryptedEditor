//
//  EncryptedTextFile.swift
//  EncryptedEditor
//
//  Created by DD on 14/03/2026.
//

import Foundation
import CryptoKit

struct EncryptedTextDocument {
    var text: String = "Hello world"
    
    init() {}
    
    init(fileURL: URL, key:String) throws {
        
        let encrypted = try Data(contentsOf: fileURL)
        
        text = try CryptoHelper.decrypt(encrypted, password: key)
    }
    
    func save(to url: URL, key:String) throws {
        
        let encrypted = try CryptoHelper.encrypt(text, password: key)
        
        try encrypted.write(to: url)
    }
}


