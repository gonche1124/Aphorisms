//
//  Quote.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/16/24.
//
//

import Foundation
import SwiftData


@Model 
public class Quote {
    
    //Variables
    var authorName: String?
    var favorite: Bool = false
    var quoteText: String
    var quoteTextFuzzy: String
    var author: Author?
    
    //Relationships
    @Relationship(inverse: \Tag.quotes) var tags: [Tag]?
    @Relationship(inverse: \Theme.quotes) var themes: [Theme]
    
    //Initalizers
    public init(quoteText: String, themes: [Theme] = []) {
        self.quoteText = quoteText
        self.themes = themes
        self.quoteTextFuzzy = quoteText.trimmingCharacters(in: .whitespacesAndNewlines)

    }
    

#warning("The property \"derived\" on Quote:authorName is unsupported in SwiftData.")

}
