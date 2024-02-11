//
//  ScopeEnum.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 12/6/23.
//

import Foundation
import SwiftUI

/// Enum used to determine the type of scope to search
enum AphorismosScopes: String, Identifiable, Hashable{
    case Top, Quotes, Authors, Tags, Themes
    var id: Self { self }
    
    static var allCases:[AphorismosScopes] {
        [.Quotes, .Authors, .Themes, .Top]
    }
}

/// Extensions to help draw the Card
extension AphorismosScopes {
    
    /// textCase style for Card
    var textCase:Text.Case?{
        switch self {
        case .Tags, .Themes:
            Text.Case.uppercase
        default:
            .none
        }
    }
    
    /// fontWeight for Card Style
    var fontWeight:Font.Weight{
        switch self {
        case .Top:
            Font.Weight.light
        case .Quotes:
            Font.Weight.ultraLight
        case .Authors:
            Font.Weight.semibold
        case .Themes, .Tags:
            Font.Weight.semibold
        }
    }
    
    /// font for card style
    var font:Font?{
        switch self {
        case .Top, .Quotes, .Authors:
            nil
        case .Tags, .Themes:
            Font.title3
        }
    }
}
