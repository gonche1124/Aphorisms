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


@Model final public class Author {
    var name: String
    var nameFuzzy: String
    var totalQuotes: Int32?
    @Relationship(deleteRule: .cascade, inverse: \Quote.author) var quotes: [Quote]?
    
    public init(name: String) {
        self.name = name
        self.nameFuzzy = name.trimmingCharacters(in: .whitespacesAndNewlines)

    }
    

#warning("The property \"derived\" on Author:totalQuotes is unsupported in SwiftData.")

}

//MARK: - Predicates
extension Author {
    
    static var allAuthors:FetchDescriptor<Author>{
        FetchDescriptor<Author>()
    }
}



//Makes the name updatebale visible through a protocol.
extension Author: UpdateName {
    
    func update(name:String){
        self.setValue(forKey: \.name, to: name)
    }
}
