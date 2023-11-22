//
//  ExportWrappers.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/22/23.
//

import Foundation
import UniformTypeIdentifiers
import Swift
import SwiftUI

struct JSONDocument:FileDocument{
    static var readableContentTypes: [UTType] = [.json]
    
    var jsonData : Data?
    
    init(configuration: ReadConfiguration) throws {
        guard let data = configuration.file.regularFileContents else {
            jsonData = nil
            return
        }
        self.jsonData = data
    }
    
    init(data:Data){
        self.jsonData = data
    }
    
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: jsonData!)
    }
}
