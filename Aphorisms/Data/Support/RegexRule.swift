//
//  RegexRule.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/26/23.
//

import Foundation
import NaturalLanguage

//Struct Wrapper with Active value
struct RuleWrapper:Identifiable{
    
    var isActive:Bool = false
    var title:String
    var description:String
    var rule:RuleEnum
    
    var id:String{
        switch self.rule {
        case .regex(let item):
            item
        case .nlp(let nLTagScheme):
            nLTagScheme.rawValue
        case .split(let item):
            item
        }
    }
    
    //Custrom Inits. Move into extension.
    init(_ title:String, pattern:String, description:String){
        self.title = title
        self.description = description
        self.rule = .regex(pattern)
    }
    
    init(_ title:String, splitWord:String, description:String){
        self.title = title
        self.description = description
        self.rule = .split(splitWord)
    }
   
    init(_ title:String, tagger:NLTagScheme, description:String){
        self.title = title
        self.description = description
        self.rule = .nlp(tagger)
    }
}

enum RuleEnum{
    case regex(String), nlp(NLTagScheme), split(String)
}

/// Enum that holds regex and NPLS rules to apply
enum Rules: Hashable, Identifiable{
    case regex(RegexRule), nlp(NLPRule), split(SplitRule)
    
    var id: Self {
        return self
    }
    
    var title:String{
        switch self {
        case .regex(let regexRule):
            regexRule.title
        case .nlp(let nLPRule):
            nLPRule.title
        case .split(let splitRule):
            splitRule.title
        }
    }
    
    var description:String{
        switch self {
        case .regex(let regexRule):
            regexRule.description
        case .nlp(let nLPRule):
            nLPRule.description
        case .split(let splitRule):
            splitRule.description
        }
    }
    
    var isActive:Bool{
        get{
            switch self {
            case .regex(var regexRule):
                regexRule.isActive
            case .nlp(var nLPRule):
                nLPRule.isActive
            case .split(var splitRule):
                splitRule.isActive
            }
        }
        // this is needed toa void error of read only property
        nonmutating set {
            switch self {
            case .regex(var regexRule):
                regexRule.isActive = newValue
            case .nlp(var nLPRule):
                nLPRule.isActive = newValue
            case .split(var splitRule):
                splitRule.isActive = newValue
            }
        }
    }
}

//MARK: -
struct NLPRule:Hashable, Identifiable{
    var title:String
    var tagScheme:NLTagScheme
    var description:String
    var isActive:Bool = false
    
    var id: String{
        tagScheme.rawValue
    }
}

//MARK: -
struct SplitRule:Hashable, Identifiable{
    var title:String
    var splitWord:String
    var description:String
    var isActive:Bool = false
    
    var id:String{
        self.splitWord
    }
}

//MARK: -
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


