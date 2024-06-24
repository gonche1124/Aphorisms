//
//  NavigationElement.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/9/23.
//

import SwiftUI
import SwiftData


enum NavItem: Identifiable, CustomStringConvertible {
    
    case AllQuotes, Favorites, Authors, Themes, tag(Tag), FilteredQuotes(Predicate<Quote>), Search, Tags
    
}




extension NavItem:Hashable {}

/// Equatable Conformance
//extension NavItem:Equatable{
//    static func == (lhs: NavItem, rhs: NavItem) -> Bool {
//      
//        
//        switch (lhs, rhs) {
//        case (.FilteredQuotes(let lPred),.FilteredQuotes(let rPred)):
//            return lPred.description == rPred.description
//        case (.AllQuotes, _):
//            <#code#>
//        case (.Favorites, _):
//            <#code#>
//        case (.Authors, _):
//            <#code#>
//        case (.Themes, _):
//            <#code#>
//        case (.tag(_), _):
//            <#code#>
//        case (.Search, _):
//            <#code#>
//        case (.Tags, _):
//            <#code#>
//        case (_, .AllQuotes):
//            <#code#>
//        case (_, .Favorites):
//            <#code#>
//        case (_, .Authors):
//            <#code#>
//        case (_, .Themes):
//            <#code#>
//        case (_, .tag(_)):
//            <#code#>
//        case (_, .Search):
//            <#code#>
//        case (_, .Tags):
//            <#code#>
//        }
//        
//    }
//}



extension NavItem {
    
    //identifiable conformance so it can be iterated in a ForEach loop.
    var id:Self{
        return self
    }
    
    
    
    /// CustomStringConvertible conformance
    var description: String {
        switch self {
        case .AllQuotes:  String(localized: "NavItem.AllQuotes", comment: "name of the library of quotes")
        case .Authors:  String(localized:"NavItem.Authors", comment:"name of the library of authors")
        case .Themes:  String(localized: "NavItem.Themes", comment: "name of the library of authors")
        case .Favorites:  String(localized:"NavItem.Favorites", comment:"name of the library of favorites")
        case .tag: String(localized:"NavItem.Tags", comment: "name of the library of tags")
        case .Search: String(localized:"NavItem.Search", comment: "name of the library for search")
        case .Tags: String(localized: "NavItem.Tags", comment: "name of the library of Tags")
        default:
            String("NavItem.TBD")
        }
    }
    
    var title: String {
        switch self {
        case .AllQuotes, .Authors, .Favorites, .Themes, .Tags:
            self.description
        case .tag(let tag):
            tag.unwrappedName
        default:
            "TBD"
        }
    }
    
    var image: String {
        switch self {
        case .AllQuotes:
            "quote.opening"//"list.bullet.circle.fill"
        case .Favorites:
            "heart.fill"
        case .Authors:
            "person.2.fill"//"person.2"
        case .Themes:
            "theatermasks.fill"//"pencil.tip"
        case .tag, .Tags:
            "tag.fill"
        case .FilteredQuotes(_):
            "transmission"
        case .Search:
            "magnifyingglass"//"magnifyingglass"
        }
    }
    
    
    
    //Used to itertae over a subset of the cases
    static var libraryCases:[NavItem]{
        [.AllQuotes, .Authors, .Themes, .Favorites]
    }
    
}






