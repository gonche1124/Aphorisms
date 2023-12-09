//
//  UpdaterType.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 12/4/23.
//

import Foundation
import CoreData
import SwiftUI

/// Use this enum to encapsulate the different core data entities in the model.
enum updaterType:Hashable, Identifiable{
    case quote(Quote)
    case author(Author)
    case tag(Tag)
    case topic(Theme)
    
    var id:Self{
        return self
    }
}

//MARK: - Custom init
extension updaterType{
    
    
    init?(create entityType: NSManagedObject.Type, withValue:String, in moc:NSManagedObjectContext){
        switch entityType{
        case is Tag.Type:
            let newEntity = Tag(context: moc)
            newEntity.name = withValue
            self = .tag(newEntity)
        case is Author.Type:
            let newEntity = Author(context: moc)
            newEntity.name = withValue
            self = .author(newEntity)
        case is Theme.Type:
            let newEntity = Theme(context: moc)
            newEntity.name = withValue
            self = .topic(newEntity)
        case is Quote.Type:
            let newEntity = Quote(context: moc)
            newEntity.quoteText = withValue
            self = .quote(newEntity)
        default:
            return  nil
        }
    }
    
}

//MARK: - Description
extension updaterType {
    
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
    
    /// Returns the NSMAnagedObject associated in the raw value.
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

//MARK: - Views
extension updaterType {
    /// Shows the corresponding view to edit
    @ViewBuilder
    func showUpdateView()-> some View{
        switch self{
        case let .author(author):
            EntityEditor(entity: author)
        case let .quote(quote):
            ModifyQuote(quote)
        case let .tag(tag):
            EntityEditor(entity: tag)
        case let .topic(topic):
            EntityEditor(entity: topic)
        }
    }
}
