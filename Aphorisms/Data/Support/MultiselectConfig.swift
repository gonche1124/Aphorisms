//
//  MultiselectConfig.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/29/23.
//

import Foundation
import CoreData

/// Struct to hold state of filtered list
struct SelectionListConfig{
    var searchText = "" {
        didSet {
            predicate = searchText.isEmpty ? nil : createPredicate(searchText)//NSPredicate(format: "name BEGINSWITH[cd] %@", searchText)
        }
    }
    
    var predicate:NSPredicate?
    
    var  createPredicate: (String)->NSPredicate
    
    init(_ createPredicate: @escaping (String) -> NSPredicate) {
        self.createPredicate = createPredicate
    }
}
