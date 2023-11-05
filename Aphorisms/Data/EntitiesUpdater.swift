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
    
}
