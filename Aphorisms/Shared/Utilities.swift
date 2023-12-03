//
//  Utilities.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/29/23.
//

import Foundation
import Swift
import SwiftUI
import CoreData



//MARK: - 
//Extension to convert String class to Identifiable.
// https://stackoverflow.com/questions/67977092/swiftui-initialzier-requires-string-conform-to-identifiable
extension String:Identifiable{
    public typealias ID = Int
    public var id: Int {
        return hash
    }
}

extension String{
    
    var fuzzyString:String{
        self.folding(options:  [.diacriticInsensitive, .widthInsensitive, .caseInsensitive], locale: .current).replacingOccurrences(of: "[^A-Za-z0-9]+", with: "",options: [.regularExpression])
    }
}

extension Collection {
    var second: Element? { dropFirst().first }
}

