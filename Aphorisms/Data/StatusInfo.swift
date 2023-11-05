//
//  StatusInfo.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/4/23.
//

import Foundation

/// Struct to keep information about a long running prpcess
struct StatusInfo {
    var title:String
    var subtitle:String
    var current:Double?
    var total:Double?
    
    init(title: String = "", subtitle: String = "", current: Double? = nil, total: Double? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.current = current
        self.total = total
    }
    
    var isDetermined:Bool{
        guard let current else { return false }
        
        guard let total else { return false }
        
        return current <= total
    }
    
    var currentProgress:Double{
        isDetermined ? (current ?? 0) / (total ?? 1) : 0
    }
}
