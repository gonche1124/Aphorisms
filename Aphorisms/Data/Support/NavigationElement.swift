//
//  NavigationElement.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/9/23.
//

import SwiftUI


enum NavItem:Hashable, Identifiable, CustomStringConvertible {
    
    case AllQuotes, Favorites, Authors, Themes, tag(Tag), FilteredQuotes(NSPredicate), Search, Tags
    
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
        self.description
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
//    static var libraryCases:[NavItem]{
//        [.AllQuotes, .Authors, .Themes, .Favorites]
//    }
    
    //identifiable conformance so it can be iterated in a ForEach loop.
    var id:Self{
        return self
    }
    
    //Returns the Entity
//    var entity:NSEntityDescription{
//        switch self {
//        case .AllQuotes, .Favorites:
//             Quote.entity()
//        case .Authors:
//             Author.entity()
//        case .Themes:
//             Theme.entity()
//        case .tag:
//             Tag.entity()
//        default:
//             NSManagedObject.entity()
//        }
//    }
}






