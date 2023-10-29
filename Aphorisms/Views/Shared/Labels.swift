//
//  Labels.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/26/23.
//

import Foundation
import SwiftUI

//TODO: Move inot Library Framework

/// Convinience lables reused through out the App
extension Label where Icon == Image, Title==Text{
    
    static var editLabel:Label{
        Label("Edit", systemImage: "pencil")
    }
    
    static var deleteLabel:Label{
        Label("Delete", systemImage: "trash")
    }
    
    static var shareLabel:Label{
        Label("Share", systemImage: "square.and.arrow.up")
    }
    
    static var moreActions:Label{
        Label("More Actions", systemImage: "ellipsis.circle")
    }
    
    static var favoritesLabel:Label{
        Label("Favorites", systemImage: "heart.fill")
    }
    
    static var authorsLabel:Label{
        Label("Authors", systemImage: "person.2")
    }
    
    static var themesLabel:Label{
        Label("Themes", systemImage: "pencil.tip")
    }
    
    static var allQuotesLabel:Label{
        Label("Quotes", systemImage: "list.bullet")
    }
    
    static var loveLabel:Label{
        Label("Love", systemImage: "heart")
    }
    
    static var unloveLabel:Label{
        Label("Unlove", systemImage: "heart")
    }
    
    static var newTag:Label{
        Label("New Tag", systemImage: "tag.fill")
    }
    
    static var addQuote:Label{
        Label("Add Quote", systemImage: "plus")
    }
    
    static var addNew:Label{
        Label("New", systemImage: "plus")
    }
    
    static var settings:Label{
        Label("Settings", systemImage: "gear")
    }
    
}

//TODO; Test this on the multiple items
//ContentView()
//    .toolbar(id: "items") {
//        ToolbarItem(id: "media") {
//            ControlGroup {
//                MediaButton()
//                ChartButton()
//                GraphButton()
//            } label: {
//                Label("Plus", systemImage: "plus")
//            }
//        }
//    }
