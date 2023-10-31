//
//  EditType.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/30/23.
//

import Foundation

/// enum to define the mofify view action style
enum EditType{
    case new, edit
    
    var windowTitle:String{
        switch self {
        case .new:
            return "New Quote"
        case .edit:
            return "Edit Quote"
        }
    }
    
    var buttonTitle:String{
        switch self {
        case .new:
            return "Create"
        case .edit:
            return "Update"
        }
    }
}
