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
public class Quote:Codable {
    
    //Index and uniqueness
    #Index<Quote>([\.quoteText], [\.quoteTextFuzzy], [\.favorite])
    #Unique<Quote>([\.quoteTextFuzzy])
    
    //Variables
    //var authorName: String?
    var favorite: Bool = false
    var quoteText: String
    var quoteTextFuzzy: String
    var author: Author?
    
    //Relationships
    @Relationship(inverse: \Tag.quotes) var tags: [Tag]?
    @Relationship(inverse: \Theme.quotes) var themes: [Theme]
    
    //Derived Attributes:
    var themeCount:Int{
        self.themes.count
    }
    
    var tagCount:Int{
        self.tags?.count ?? 0
    }
    
    //Initalizers
    public init(quoteText: String, themes: [Theme] = []) {
        self.quoteText = quoteText
        self.themes = themes
        self.quoteTextFuzzy = quoteText.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    
    //MARK: - Codable conformance:
    enum CodingKeys:CodingKey {
        case quoteText, quoteTextFuzzy, favorite, author, topic, tags
    }
    
    required public init(from decoder:Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        quoteText = try container.decode(String.self, forKey: .quoteText)
        quoteTextFuzzy = (try container.decode(String.self, forKey: .quoteText)).trimmingCharacters(in: .whitespacesAndNewlines)
        favorite = false
        author = try container.decode(Author.self, forKey: .author)
        themes = [try container.decode(Theme.self, forKey: .topic)]
        tags = try container.decode([Tag].self, forKey:.tags)
    }
    
    public func encode(to encoder:Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(quoteText, forKey: .quoteText)
        try container.encode(favorite, forKey: .favorite)
        
    }

#warning("The property \"derived\" on Quote:authorName is unsupported in SwiftData.")

}


//MARK: - Predicates
extension Quote {
    
    static var allQuotes:FetchDescriptor<Quote>{
        FetchDescriptor<Quote>()
    }
    
    /// FetchedDescriptor for all quotes that are favorites.
    static var favoriteQuotes:FetchDescriptor<Quote>{
        FetchDescriptor<Quote>(predicate: #Predicate{$0.favorite == true})
    }
    
}
