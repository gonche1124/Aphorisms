//
//  EntitiesUpdater.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/4/23.
//

import Foundation
import CoreData

class EntitiesUpdatter:ObservableObject{
    //Update a entity
    @Published var updateTag:Tag? = nil
    @Published var updateAuthor:Author? = nil
    @Published var updateTheme:Theme? = nil
    @Published var updateQuote:Quote? = nil
    
    //update generic
    @Published var deleteEntity:updaterType? = nil
    @Published var updateEntity:updaterType? = nil
    
    @Published var test:Bool = false
    
    
    public enum updaterType:Hashable, Identifiable{
        case quote(Quote)
        case author(Author)
        case tag(Tag)
        case topic(Theme)
        
        var id:Self{
            return self
        }
    }
    
}



