//
//  EntitiesStruct.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/30/23.
//

import Foundation
import GoncheLibrary

//NOTES: Hashable for NavigationLink to work
//NOTES Identifiable for ForEach to work
//MARK: -
struct QuoteStruct:Hashable{
    var quoteText:String
    var favorite:Bool = false
    var author:AuthorStruct
    var topics:[ThemeStruct]
    var tags:[TagStruct]
}

/// Decodable conformance
extension QuoteStruct: Decodable{
    
    enum CodingKeys: String, CodingKey {
            case quoteText
            case author
            case topic
            case tags
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        
        quoteText = try values.decode(String.self, forKey: .quoteText)
        author = try values.decode(AuthorStruct.self, forKey: .author)
        
        //if it is empty assign "EMPTY"
        //TODO: REVIEW
        author.name = author.name.isEmpty ? "empty error" : author.name
        
        //Check to see if Theme is an array or a single value
        do {
            self.topics = [try values.decode(ThemeStruct.self, forKey: .topic)]
            
        } catch DecodingError.typeMismatch {
            self.topics = try values.decode([ThemeStruct].self, forKey: .topic)
        }
    
        tags = try values.decode([TagStruct].self, forKey:.tags)
        favorite = false
        
    }
}

//struct test {
//    var name:String
//    var favorite:Bool = false
//    var author:AuthorStruct
//    var topics:[ThemeStruct]
//    var tags:[TagStruct]
//}
//
//extension test: Codable{}

extension QuoteStruct:Encodable{
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(author, forKey: .author)
        try container.encode(topics, forKey: .topic)
        try container.encode(tags, forKey: .tags)
        try container.encode(quoteText, forKey: .quoteText)
        //try container.encode(favorite, forKey: CodingKeys(rawValue: "favorite").)
    }
}

extension QuoteStruct:Identifiable{
    var id:Self{
        return self
    }
    
    /// Empty Theme
    static var empty:Self{
        QuoteStruct(quoteText: "", favorite: false, author: .empty, topics: [], tags: [])
    }
}


//Convinience getters
extension QuoteStruct{
    /// Shortcut for the authors name
    var authorName:String{
        self.author.name
    }
    
    /// Shortcut for the theme
//    var themeName:String{
//        self.topic.name
//    }
}

//extension QuoteStruct:Codable{}

//MARK: -
//MARK: Auhtor
//Author
struct AuthorStruct:Hashable{
    var name:String
}

extension AuthorStruct:Identifiable{
    var id:Self{
        return self
    }
    
    /// Empty Theme
    static var empty:Self{
        AuthorStruct(name: "")
    }
}

extension AuthorStruct:Codable{}

//MARK: -
//MARK: Theme
struct ThemeStruct:Hashable{
    var name:String
}

extension ThemeStruct:Identifiable{
    var id:Self{
        return self
    }
    
    /// Empty Theme
    static var empty:Self{
        ThemeStruct(name: "")
    }
}

extension ThemeStruct:Codable{}

//MARK: -
//MARK: Tag
struct TagStruct:Hashable{
    var name:String
}

extension TagStruct:Identifiable{
    var id:Self{
        return self
    }
    
    /// Empty Theme
    static var empty:Self{
        TagStruct(name: "")
    }
}

extension TagStruct:Codable{}
