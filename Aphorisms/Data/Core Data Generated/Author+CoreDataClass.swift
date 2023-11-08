//
//  Author+CoreDataClass.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/7/23.
//
//

import Foundation
import CoreData

// custom class with codable conformance
public class Author: NSManagedObject, Codable {
    
    enum CodingKeys:CodingKey{
        case name
    }
    
    //decodable conformance
    required convenience public init(from decoder: Decoder) throws {
        
        guard let context = decoder.userInfo[CodingUserInfoKey.managedObjectContext] as? NSManagedObjectContext else {
              throw DecoderConfigurationError.missingManagedObjectContext
        }

        self.init(context: context)

        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name).trimmingCharacters(in: .whitespacesAndNewlines)
        self.nameFuzzy = self.name?.fuzzyString
        
        //self.id = try container.decode(Int64.self, forKey: .id)
        //self.label = try container.decode(String.self, forKey: .label)
        //self.completions = try container.decode(Set<TodoCompletion>.self, forKey: .completions) as NSSet
    }
    
    //encodable conformance
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
    }
    
    

}

//convenience init(fromStruct:AuthorStruct, in context:NSManagedObjectContext) {
//    self.init(context: context)
//    self.name = fromStruct.name.trimmingCharacters(in: .whitespacesAndNewlines)
//    self.nameFuzzy = (name ?? "").fuzzyString
//    
//}
