//
//  NavigationElement.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/9/23.
//

import SwiftUI
import CoreData


enum NavItem:Hashable, Identifiable, CustomStringConvertible {
    var description: String {
        switch self {
        case .AllQuotes: return "Quotes"
        case .Authors: return "Authors"
        case .Themes: return "Themes"
        case .Favorites: return "Favorites"
        default:
            return "TBD"
        }
    }
    
    case AllQuotes, Favorites, Authors, Themes, Tags, FilteredQuotes(NSPredicate)
    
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
        case .Tags:
            return Tag.entity()
        default:
            return NSManagedObject.entity()
        }
    }
    
    //TODO
//    var fr:NSFetchRequest<NSFetchRequestResult>{
//        switch
//    }
    
}






