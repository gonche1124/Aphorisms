//
//  NavigationElement.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/9/23.
//

import SwiftUI
import CoreData


enum NavItem:Hashable, Identifiable, CustomStringConvertible {
    
    case AllQuotes, Favorites, Authors, Themes, tag(Tag), FilteredQuotes(NSPredicate)
    
    /// CustomStringConvertible conformance
    var description: String {
        switch self {
        case .AllQuotes:  "Quotes"
        case .Authors:  "Authors"
        case .Themes:  "Themes"
        case .Favorites:  "Favorites"
        case .tag: "Tags"
        default:
             "TBD"
        }
    }
    
    
    
    //Used to itertae over a subset of the cases
    static var libraryCases:[NavItem]{
        [.AllQuotes, .Authors, .Themes, .Favorites]
    }
    
    //identifiable conformance so it can be iterated in a ForEach loop.
    var id:Self{
        return self
    }
    
    //Returns the Entity
    var entity:NSEntityDescription{
        switch self {
        case .AllQuotes, .Favorites:
             Quote.entity()
        case .Authors:
             Author.entity()
        case .Themes:
             Theme.entity()
        case .tag:
             Tag.entity()
        default:
             NSManagedObject.entity()
        }
    }
}






