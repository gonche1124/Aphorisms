//
//  Loggers.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/2/23.
//

import Foundation
import OSLog

extension Logger {
    
    static var subsystem = Bundle.main.bundleIdentifier!
    
    /// Used to keep track of the imoprting process
    static let importLogger = Logger(subsystem: subsystem, category: "import operations")
    
    /// used to keep track of  merging opperations.
    static let mergingLogger = Logger(subsystem: subsystem, category: "merging operations")
    
    static let coreData = Logger(subsystem: subsystem, category: "core data operations")
    
    /// used for when a rule is applied to a core data entitie
    static let ruleLogger = Logger(subsystem: subsystem, category: "rule operation")
    
    
}
