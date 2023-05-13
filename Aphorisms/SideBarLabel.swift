//
//  SideBarLabel.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/12/23.
//

import SwiftUI


/// Protocol that didplays an item in the sidebar view. It contains a title, a system image name and a badge count.
protocol SideBarDisplayable{
    var title:String { get }
    var image:String { get }
    var totalItems:Int { get }
}

extension NavItem: SideBarDisplayable{
    var title: String {
        self.description
    }
    
    var image: String {
        switch self {
        case .AllQuotes:
            return "list.bullet"
        case .Favorites:
            return "heart.fill"
        case .Authors:
            return "person.2"
        case .Themes:
            return "pencil.tip"
        case .Tags:
            return "tag"
        case .FilteredQuotes(_):
            return "transmission"
        }
    }
    
    var totalItems: Int {
        return 44
    }
}

// Tag conformance
extension TagStruct:SideBarDisplayable{
    var title: String {
        self.name
    }
    
    var image: String {
        return "tag"
    }
    
    var totalItems: Int {
        return 66
    }
}
