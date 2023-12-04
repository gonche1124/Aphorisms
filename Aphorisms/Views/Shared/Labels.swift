//
//  Labels.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/26/23.
//

import Foundation
import SwiftUI

/// Convinience lables reused through out the App
extension Label where Icon == Image, Title==Text{
    
    @ViewBuilder
    static var editLabel:Label{
        Label("Edit", systemImage: "pencil.circle.fill")
    }
    
    static var editLabelLight:Label{
        Label("Edit", systemImage: "pencil.circle")
    }
    
    static var editLabelDark:Label{
        Label("Edit", systemImage: "pencil.circle.fill")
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
    
    //MARK: -
    static var favoritesLabel:Label{
        Label("Favorites", systemImage: "heart.fill")
    }
    
    static var favoritesLabelFalse:Label{
        Label("Favorite", systemImage: "heart.fill")
    }
    
    static var favoritesLabelTrue:Label{
        Label("Favorites", systemImage: "heart")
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
    
//    static var loveLabel:Label{
//        Label("Love", systemImage: "heart")
//    }
//    
//    static var unloveLabel:Label{
//        Label("Unlove", systemImage: "heart")
//    }
    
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
    
    init(iten:NavItem){
        self.init(iten.title, systemImage:iten.image)
    }
}



