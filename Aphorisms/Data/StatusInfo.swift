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

extension StatusInfo {
    //for Previews
    static var determinate20 = StatusInfo(title: "determinate20", subtitle: "at 20 %", current: 20, total: 100)
    static var determinate40 = StatusInfo(title: "determinate40", subtitle: "at 40 %", current: 40, total: 100)
    static var determinate60 = StatusInfo(title: "determinate60", subtitle: "at 60 %", current: 60, total: 100)
    static var determinate80 = StatusInfo(title: "determinate80", subtitle: "at 80 %", current: 80, total: 100)
    static var determinate100 = StatusInfo(title: "determinate100", subtitle: "done", current: 100, total: 100)
    
    static var indeterinate1 = StatusInfo(title: "indeterinate1", subtitle: "I dont know")
    static var indeterinate2 = StatusInfo(title: "indeterinate2", subtitle: "short")
    static var indeterinate3 = StatusInfo(title: "indeterinate3", subtitle: "very long message to see if here s trimming")
    static var indeterinate4 = StatusInfo(title: "indeterinate4", subtitle: "lorem ipsum")
    
}
