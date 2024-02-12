//
//  EntitiesUpdater.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/4/23.
//

import Foundation
import CoreData
import SwiftUI

class AppModel:ObservableObject{
    
    //update generic
    @Published var presentDeleteDialog:Bool = false
    @Published var deleteEntity:updaterType? {
        didSet{
            //dismiss dialog after variable is modified.
            presentDeleteDialog = (deleteEntity == nil) ? false : true
        }
    }
    
    //Update Entity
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
    
    //Settings
    @Published var showSettings:Bool = false
    
//    public enum updaterType:Hashable, Identifiable{
//        case quote(Quote)
//        case author(Author)
//        case tag(Tag)
//        case topic(Theme)
//        
//        var id:Self{
//            return self
//        }
//        
//        var description:String{
//            switch self {
//            case .quote(_):
//                 "Quote"
//            case .author(_):
//                 "Author"
//            case .tag(_):
//                 "Tag"
//            case .topic(_):
//                 "Topic"
//            }
//        }
//        
//        /// Returns the NSMAnagedObject associated in the raw value.
//        var object:NSManagedObject{
//            switch self {
//            case .quote(let quote):
//                 quote
//            case .author(let author):
//                 author
//            case .tag(let tag):
//                 tag
//            case .topic(let theme):
//                 theme
//            }
//        }
//        
//        /// Shows the corresponding view to edit
//        @ViewBuilder
//        func showUpdateView()-> some View{
//            switch self{
//            case let .author(author):
//                EntityEditor(entity: author)
//            case let .quote(quote):
//                ModifyQuote(quote)
//            case let .tag(tag):
//                EntityEditor(entity: tag)
//            case let .topic(topic):
//                EntityEditor(entity: topic)
//            }
//        }
//        
//    }
    
    /// Creates a new Entity of the given type
    public func createsNew(name:String? = nil, in moc:NSManagedObjectContext){
        let newEntity = updaterType(create: Tag.self, withValue: name ?? "", in: moc)
        //self.updateEntity = newEntity
//        let newAuthor = Author(context: moc)
//        newAuthor.name = searchString
//        appModel.updateEntity = .author(newAuthor)
        
        
    }
    
    
    
    /// deletes current selected updatter
    func deleteUpdaterSelection(){
        
    }
    
}



