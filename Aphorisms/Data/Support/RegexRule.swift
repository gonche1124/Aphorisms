//
//  RegexRule.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/26/23.
//

import Foundation

/// Enum that holds regex and NPLS rules to apply
enum Rules: Hashable, Identifiable{
    case regex(RegexRule), nlp(String)
    
    var id: Self {
        return self
    }
}

struct RegexRule:Hashable, Identifiable{
    
    var title:String
    var pattern:String
    var description:String
    var isActive:Bool = false
    
    var id:String{
        self.pattern
    }
    
    static func == (lhs: RegexRule, rhs: RegexRule) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(self.id)
    }
}


