//
//  ModelContext+Extension.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/21/24.
//

import Foundation
import SwiftData

extension ModelContext {
    
    /// Counts the entities for the given FetchDescriptor and returns 0 if an error or empty set.
    func safeCount<T:PersistentModel>(_ descriptor:FetchDescriptor<T>)-> Int {
        return (try? self.fetchCount(descriptor)) ?? 0
    }
    
}
