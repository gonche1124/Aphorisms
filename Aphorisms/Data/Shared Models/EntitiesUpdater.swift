//
//  EntitiesUpdater.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/4/23.
//

import Foundation
import CoreData

class EntitiesUpdatter:ObservableObject{
    
    //update generic
    @Published var deleteEntity:updaterType? {
        didSet{
            test = (deleteEntity == nil) ? false : true
        }
    }
    @Published var updateEntity:updaterType?
    
    @Published var test:Bool = false
    
    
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
                return "Quote"
            case .author(_):
                return "Author"
            case .tag(_):
                return "Tag"
            case .topic(_):
                return "Topic"
            }
        }
        
        var object:NSManagedObject{
            switch self {
            case .quote(let quote):
                return quote
            case .author(let author):
                return author
            case .tag(let tag):
                return tag
            case .topic(let theme):
                return theme
            }
        }
        
    }
    
    /// deletes current selected updatter
    func deleteUpdaterSelection(){
        
    }
    
}



