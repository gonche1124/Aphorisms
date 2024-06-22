//
//  Theme.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/16/24.
//
//

import Foundation
import SwiftData


@Model public class Theme {
    var name: String
    var nameFuzzy: String
    var totalQuotes: Int64?
    var quotes: [Quote]?
    public init(name: String) {
        self.name = name
        self.nameFuzzy = name.trimmingCharacters(in: .whitespacesAndNewlines)

    }
    

#warning("The property \"derived\" on Theme:totalQuotes is unsupported in SwiftData.")

}


//MARK: - Predicates
extension Theme {
    
    static var allThemes:FetchDescriptor<Theme>{
        FetchDescriptor<Theme>()
    }
    
}
