//
//  AppSettingEnum.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 12/7/23.
//

import Foundation

enum AppSettingsType: CaseIterable, Identifiable{
    case about
    case appeareance
    case utilities
    case rules
    
    var id: Self {
        return self
    }
}

extension AppSettingsType{
    
    /// Used for a label
    var title:String{
        switch self {
        case .about: String(localized: "AppSettings.home.title", comment: "About page of the settings")
        case .appeareance: String(localized:"AppSettings.appeareance.title", comment: "Appearence title of the settings")
        case .utilities: String(localized:"Appsettings.utilities.title", comment: "Utilities title in the settings view")
        case .rules: String(localized:"Appsettings.rules.totle", comment: "Rules title in the settings")
        }
    }
    
    var systemImageString:String{
        switch self {
        case .about: "list.and.film"
        case .appeareance: "list.and.film"
        case .utilities: "list.and.film"
        case .rules: "list.and.film"
        }
    }
}
