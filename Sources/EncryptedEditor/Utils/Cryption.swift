//
//  Cryption.swift
//  EncryptedEditor
//
//  Created by DD on 14/03/2026.
//

import CryptoKit
import Foundation

import Foundation
import CryptoKit

enum CryptoHelper {

    struct EncryptedPackage: Codable {
        let salt: Data
        let combined: Data
    }

    // MARK: - Key Generation

    static func generateKey(password: String, salt: Data) -> SymmetricKey {
        let passwordData = Data(password.utf8)

        let derived = HKDF<SHA256>.deriveKey(
            inputKeyMaterial: SymmetricKey(data: passwordData),
            salt: salt,
            info: Data("EncryptedEditorKey".utf8),
            outputByteCount: 32
        )

        return derived
    }

    // MARK: - Random Salt

    static func generateSalt(length: Int = 16) -> Data {
        var salt = Data(count: length)
        _ = salt.withUnsafeMutableBytes {
            SecRandomCopyBytes(kSecRandomDefault, length, $0.baseAddress!)
        }
        return salt
    }

    // MARK: - Encrypt

    static func encrypt(_ text: String, password: String) throws -> Data {

        let salt = generateSalt()
        let key = generateKey(password: password, salt: salt)

        let plaintext = Data(text.utf8)

        let sealedBox = try AES.GCM.seal(plaintext, using: key)

        guard let combined = sealedBox.combined else {
            throw NSError(domain: "Crypto", code: -1)
        }

        let package = EncryptedPackage(
            salt: salt,
            combined: combined
        )

        return try JSONEncoder().encode(package)
    }

    // MARK: - Decrypt

    static func decrypt(_ data: Data, password: String) throws -> String {

        let package = try JSONDecoder().decode(EncryptedPackage.self, from: data)

        let key = generateKey(password: password, salt: package.salt)

        let sealedBox = try AES.GCM.SealedBox(combined: package.combined)

        let decrypted = try AES.GCM.open(sealedBox, using: key)

        guard let string = String(data: decrypted, encoding: .utf8) else {
            throw NSError(domain: "Crypto", code: -2)
        }

        return string
    }
}
