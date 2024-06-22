//
//  Tag.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/16/24.
//
//

import Foundation
import SwiftData


@Model public class Tag {
    var name: String
    var nameFuzzy: String
    var totalQuotes: Int64?
    var quotes: [Quote]?
    public init(name: String) {
        self.name = name
        self.nameFuzzy = name.trimmingCharacters(in: .whitespacesAndNewlines)

    }
    

#warning("The property \"derived\" on Tag:totalQuotes is unsupported in SwiftData.")

}

//MARK: - Predicates
extension Tag {
    
    static var allTags:FetchDescriptor<Tag>{
        FetchDescriptor<Tag>()
    }
    
}
