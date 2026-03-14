//
//  DocumentGroup.swift
//  EncryptedEditor
//
//  Created by DD on 14/03/2026.
//

import SwiftCrossUI
import Foundation

/*
public struct DocumentGroup<Document: FileDocument, Content: View>: Scene {

    public typealias Node = DocumentGroupNode<Document, Content>

    let newDocument: () -> Document
    let content: (Document) -> Content
    let title: String
    let id: String?

    public init(
        _ title: String? = nil,
        id: String? = nil,
        newDocument: @escaping () -> Document,
        @ViewBuilder content: @escaping (Document) -> Content
    ) {
        #if os(WASI)
        self.title = title ?? "Document"
        #else
        self.title = title ?? ProcessInfo.processInfo.processName
        #endif

        self.id = id
        self.newDocument = newDocument
        self.content = content
    }
}

final class DocumentReference<Document: FileDocument, Content: View> {

    var document: Document
    var url: URL?

    let window: WindowReference<DocumentGroup<Document, Content>>

    init<Backend: AppBackend>(
        document: Document,
        url: URL?,
        scene: DocumentGroup<Document, Content>,
        backend: Backend,
        environment: EnvironmentValues,
        onClose: @escaping () -> Void
    ) {
        self.document = document
        self.url = url

        self.window = WindowReference(
            scene: scene,
            backend: backend,
            environment: environment,
            onClose: onClose
        )
    }
}

public final class DocumentGroupNode<Document: FileDocument, Content: View>: SceneGraphNode {
    public func update<Backend>(_ newScene: DocumentGroup<Document, Content>?, backend: Backend, environment: SwiftCrossUI.EnvironmentValues) -> SwiftCrossUI.SceneUpdateResult where Backend : SwiftCrossUI.AppBackend {
        <#code#>
    }
    

    public typealias NodeScene = DocumentGroup<Document, Content>

    private var scene: NodeScene

    private var documents: [UUID: DocumentReference<Document, Content>] = [:]

    public init<Backend: AppBackend>(
        from scene: NodeScene,
        backend: Backend,
        environment: EnvironmentValues
    ) {
        self.scene = scene
    }

    public func updateNode(
        _ newScene: NodeScene?,
        environment: EnvironmentValues
    ) -> SceneNodeUpdateResult {

        if let newScene {
            self.scene = newScene
        }

        return .leafScene()
    }

    public func update<Backend: AppBackend>(
        backend: Backend,
        environment: EnvironmentValues
    ) {

        if let id = scene.id {

            environment.openWindowFunctionsByID.value[id] = { [weak self] in
                guard let self else { return }

                let document = self.scene.newDocument()

                let docID = UUID()

                let reference = DocumentReference(
                    document: document,
                    url: nil,
                    scene: self.scene,
                    backend: backend,
                    environment: environment,
                    onClose: { self.documents[docID] = nil }
                )

                self.documents[docID] = reference

                _ = reference.window.update(
                    nil,
                    backend: backend,
                    environment: environment
                )
            }
        }

        for reference in documents.values {

            reference.window.update(
                scene,
                backend: backend,
                environment: environment
            )
        }
    }
}
*/
