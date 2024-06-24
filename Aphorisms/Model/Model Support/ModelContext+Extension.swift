//
//  ModelContext+Extension.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/21/24.
//

import Foundation
import SwiftData
import SwiftUI

extension ModelContext {
    
    /// Counts the entities for the given FetchDescriptor and returns 0 if an error or empty set.
    func safeCount<T:PersistentModel>(_ descriptor:FetchDescriptor<T>)-> Int {
        return (try? self.fetchCount(descriptor)) ?? 0
    }
    
    /// Returns the number of objects associated with each navItem or -1 if it is a new case.
    func count(_ item:NavItem)->Int {
        switch item {
        case .AllQuotes:
            self.safeCount(Quote.allQuotes)
        case .Authors:
            self.safeCount(Author.allAuthors)
        case .Themes:
            self.safeCount(Theme.allThemes)
        case .Tags:
            self.safeCount(Tag.allTags)
        case .Favorites:
            self.safeCount(Quote.favoriteQuotes)
        case .tag(let tag):
            tag.totalQuotes
        default:
            -1
        }
    }
}


