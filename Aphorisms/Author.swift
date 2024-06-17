//
//  Author.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/16/24.
//
//

import Foundation
import SwiftData


@Model public class Author {
    var name: String
    var nameFuzzy: String = ""
    var totalQuotes: Int32?
    @Relationship(deleteRule: .cascade, inverse: \Quote.author) var quotes: [Quote]?
    public init(name: String) {
        self.name = name

    }
    

#warning("The property \"derived\" on Author:totalQuotes is unsupported in SwiftData.")

}
