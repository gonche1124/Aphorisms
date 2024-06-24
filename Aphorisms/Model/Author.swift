//
//  Author.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/16/24.
//
//

import Foundation
import SwiftData
import SwiftUI

//TODO: Move to its own file
protocol UpdateName{
    func update(name:String)
}


@Model final public class Author:Codable {
    
    
    //Index and uniqueness
    #Index<Author>([\.name], [\.nameFuzzy])
    #Unique<Author>([\.nameFuzzy])
    
    // Attributes
    var name: String
    var nameFuzzy: String
    @Relationship(deleteRule: .cascade, inverse: \Quote.author) var quotes: [Quote]?
    
    //Derived Attributes
    var totalQuotes:Int{
        self.quotes?.count ?? 0
    }
    
    // Initializer
    public init(name: String) {
        self.name = name
        self.nameFuzzy = name.trimmingCharacters(in: .whitespacesAndNewlines)

    }
    
    //MARK: -
    enum CodingKeys:CodingKey{
        case name
    }
    
    public required init(from decoder:Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        nameFuzzy = (try container.decode(String.self, forKey: .name)).trimmingCharacters(in: .whitespacesAndNewlines)
        
    }
    
    public func encode(to encoder:Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
    }

#warning("The property \"derived\" on Author:totalQuotes is unsupported in SwiftData.")

}

//MARK: - Predicates
extension Author {
    
    static var allAuthors:FetchDescriptor<Author>{
        FetchDescriptor<Author>()
    }
    
    var quotesFetchDescriptor:FetchDescriptor<Quote>{
        FetchDescriptor<Quote>(predicate: self.quotesPredicate, sortBy:[SortDescriptor(\Quote.quoteText)])
    }
    
    var quotesPredicate:Predicate<Quote>{
        return #Predicate<Quote>{ quote in
            quote.author == self
        }
    }
}



//Makes the name updatebale visible through a protocol.
extension Author: UpdateName {
    
    func update(name:String){
        self.setValue(forKey: \.name, to: name)
    }
}
