//
//  Theme.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/16/24.
//
//

import Foundation
import SwiftData


@Model public class Theme: Codable {
    
    //Index and uniqueness
    #Index<Theme>([\.name], [\.nameFuzzy])
    #Unique<Theme>([\.nameFuzzy])
    
    //Attributes
    var name: String
    var nameFuzzy: String
    var quotes: [Quote]?
    
    //Derived Attributes
    var totalQuotes:Int{
        self.quotes?.count ?? 0
    }
    
    /// Main init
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
        let decodedName = try container.decode(String.self, forKey: .name)
        name = decodedName
        nameFuzzy = decodedName.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    public func encode(to encoder:Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
    }
    

#warning("The property \"derived\" on Theme:totalQuotes is unsupported in SwiftData.")

}

extension Theme{
    
    //Returns the list aof associated themes.
    var authorList:[Author]{
        self.quotes?.compactMap{$0.author}.uniqued().map{$0} ?? []
    }
}



