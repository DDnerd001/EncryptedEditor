//
//  FileDocument.swift
//  EncryptedEditor
//
//  Created by DD on 14/03/2026.
//

import Foundation

public protocol FileDocument {
    init()
    init(fileURL: URL) throws
    func save(to url: URL) throws
}
