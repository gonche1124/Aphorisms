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

//NOTES: Hashable for NavigationLink
//NOTES Identifiable for ForEach
struct Quote:Hashable{
    var quoteText:String
}

extension Quote:Identifiable{
    var id:Self{
        return self
    }
}

//Author
struct Author:Hashable{
    var name:String
    var quotePredicate:NSPredicate{
        return NSPredicate(format: "name CONTAINS[cd] %@", name)
    }
}

extension Author:Identifiable{
    var id:Self{
        return self
    }
}

//Theme
struct Theme:Hashable{
    var name:String
    var quotePredicate:NSPredicate{
        return NSPredicate(format: "name CONTAINS[cd] %@", name)
    }
}

extension Theme:Identifiable{
    var id:Self{
        return self
    }
}

//Tag
struct Tag:Hashable{
    var name:String
    var quotePredicate:NSPredicate{
        return NSPredicate(format: "name CONTAINS[cd] %@", name)
    }
}

extension Tag:Identifiable{
    var id:Self{
        return self
    }
}




//Extension to convert String class to Identifiable.
// https://stackoverflow.com/questions/67977092/swiftui-initialzier-requires-string-conform-to-identifiable
extension String:Identifiable{
    public typealias ID = Int
    public var id: Int {
        return hash
    }
}
