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
    
    static let importLogger = Logger(subsystem: subsystem, category: "import operations")
    
    static let mergingLogger = Logger(subsystem: subsystem, category: "merging operations")
    
    static let coreData = Logger(subsystem: subsystem, category: "core data operations")
    
    
}
