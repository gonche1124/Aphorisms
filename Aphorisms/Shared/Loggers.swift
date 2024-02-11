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
    static let importLogger:Logger = {
        var logger = OSLog(subsystem: subsystem, category: "import operations")
        logger = .disabled
        return Logger(logger)
    }()
    
    /// used to keep track of  merging opperations.
    static let mergingLogger:Logger = {
       var logger = OSLog(subsystem: subsystem, category: "merging operations")
       logger = .disabled
       return Logger(logger)
    }()
    
    static let coreData = Logger(subsystem: subsystem, category: "core data operations")
    
    /// used for when a rule is applied to a core data entitie
    static let ruleLogger : Logger = {
        var logger = OSLog(subsystem: subsystem, category: "rule operation")
        //logger = .disabled
        return Logger(logger)
    }()
    
    /// used for testing
    static let testingLogger : Logger = {
        var logger = OSLog(subsystem: subsystem, category: "testing")
        //logger = .disabled
        return Logger(logger)
    }()
    
  
}
