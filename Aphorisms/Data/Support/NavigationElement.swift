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
        case .AllQuotes: return "Quotes"
        case .Authors: return "Authors"
        case .Themes: return "Themes"
        case .Favorites: return "Favorites"
        case .tag:return "Tags"
        default:
            return "TBD"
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
            return Quote.entity()
        case .Authors:
            return Author.entity()
        case .Themes:
            return Theme.entity()
        case .tag:
            return Tag.entity()
        default:
            return NSManagedObject.entity()
        }
    }
}






