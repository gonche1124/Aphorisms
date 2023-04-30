//
//  NavigationElement.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/9/23.
//

import SwiftUI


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
    
}






