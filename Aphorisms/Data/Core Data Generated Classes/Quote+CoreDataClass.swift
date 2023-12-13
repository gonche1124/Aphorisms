//
//  Quote+CoreDataClass.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/7/23.
//
//

import Foundation
import CoreData


public class Quote: NSManagedObject, Codable {

    //decodable conformance
    enum CodingKeys: CodingKey {
        case quoteText
        case author
        case topic
        case tags
    }
    
    required  public convenience init(from decoder: Decoder) throws {
        
        guard let context = decoder.userInfo[CodingUserInfoKey.managedObjectContext] as? NSManagedObjectContext else {
              throw DecoderConfigurationError.missingManagedObjectContext
        }
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
    
        self.init(context: context)
        self.quoteText = try container.decode(String.self, forKey: .quoteText).trimmingCharacters(in: .whitespacesAndNewlines)
        self.quoteTextFuzzy = quoteText?.fuzzyString
        self.author = try container.decode(Author.self, forKey: .author)
        self.favorite = false

        self.themes = try container.decode(Set<Theme>.self, forKey: .topic) as NSSet
        self.tags = try container.decode(Set<Tag>.self, forKey: .tags) as NSSet
    }
    
    //encodable conformance
    public func encode(to encoder: Encoder) throws {
        print("will encode share")
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(author, forKey: .author)
        try container.encode(themes as! Set<Theme>, forKey: .topic)
        try container.encode(tags as! Set<Tag>, forKey: .tags)
        try container.encode(quoteText, forKey: .quoteText)
    }
    
    enum ValidationError: Error {
            case invalid
        }
    func testCSV() throws -> Data{
        let test = "Name,Email\nPete,pete@example.com"
                if let data = test.data(using: .utf8) {
                    return data
                }
                else {
                    throw ValidationError.invalid
                }
    }
    
}
