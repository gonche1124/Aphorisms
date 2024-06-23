//
//  Tag.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/16/24.
//
//

import Foundation
import SwiftData


@Model public class Tag: Codable {
    
    //Attributes
    var name: String
    var nameFuzzy: String
    var quotes: [Quote]?
    
    //Derived attributes
    var totalQuotes:Int{
        self.quotes?.count ?? 0
    }
    
    // Init
    public init(name: String) {
        self.name = name
        self.nameFuzzy = name.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    //MARK: - Codable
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
    

#warning("The property \"derived\" on Tag:totalQuotes is unsupported in SwiftData.")

}

//MARK: - Predicates
extension Tag {
    
    static var allTags:FetchDescriptor<Tag>{
        FetchDescriptor<Tag>()
    }
    
}
