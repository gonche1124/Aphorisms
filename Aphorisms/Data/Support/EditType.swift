//
//  EditType.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/30/23.
//

import Foundation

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
