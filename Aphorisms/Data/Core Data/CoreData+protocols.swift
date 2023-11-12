//
//  CoreData+protocols.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/26/23.
//

import Foundation
import CoreData

protocol Unwrappable{
    var unwrappedPrincipal:String {get}
}

protocol SmartSearchabale{
    var unwrappedSearchPrincipal:String {get}
    var unwrappedFuzzySearchPrincipal:String {get}
}

protocol Related{
    var total:Int {get}
    var opposite:[String] {get}
}






//var unwrappedQuoteText:String{
//    quoteText ?? ""
//}
//
/////Remove de diacritics
//var unwrappedSearchName:String{
//    unwrappedQuoteText.folding(options:  [.diacriticInsensitive, .widthInsensitive, .caseInsensitive], locale: .current)
//}
//
///// Remove diacritics and commas, periods and non Alphanumeric characters
//var unwrappedFuzzySearch:String{
//    unwrappedSearchName.replacingOccurrences(of: "[^A-Za-z0-9]+", with: "",options: [.regularExpression])
//}
