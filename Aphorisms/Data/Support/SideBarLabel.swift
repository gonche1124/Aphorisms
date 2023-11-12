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
             "list.bullet"
        case .Favorites:
             "heart.fill"
        case .Authors:
             "person.2"
        case .Themes:
             "pencil.tip"
        case .tag:
             "tag"
        case .FilteredQuotes(_):
             "transmission"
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
