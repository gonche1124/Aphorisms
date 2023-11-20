//
//  EntitiesUpdater.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/4/23.
//

import Foundation
import CoreData
import SwiftUI

class EntitiesUpdatter:ObservableObject{
    
    //update generic
    @Published var presentDialog:Bool = false
    @Published var deleteEntity:updaterType? {
        didSet{
            presentDialog = (deleteEntity == nil) ? false : true
        }
    }
    
    
    @Published var updateEntity:updaterType?
    //Search:
    @Published var searchString:String = ""
    @Published var scopeFilters:AphorismosScopes = .Themes
    
    //navigatoin
    @Published var navPath = NavigationPath() { //not really used yet, only as input to the path.
        didSet{
            print("aa:\(navPath.count)")
        }
    }
    
    
    public enum updaterType:Hashable, Identifiable{
        case quote(Quote)
        case author(Author)
        case tag(Tag)
        case topic(Theme)
        
        var id:Self{
            return self
        }
        
        var description:String{
            switch self {
            case .quote(_):
                 "Quote"
            case .author(_):
                 "Author"
            case .tag(_):
                 "Tag"
            case .topic(_):
                 "Topic"
            }
        }
        
        var object:NSManagedObject{
            switch self {
            case .quote(let quote):
                 quote
            case .author(let author):
                 author
            case .tag(let tag):
                 tag
            case .topic(let theme):
                 theme
            }
        }
        
    }
    
    /// deletes current selected updatter
    func deleteUpdaterSelection(){
        
    }
    
}



