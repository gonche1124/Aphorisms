//
//  SettingsSideBar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/21/23.
//

import SwiftUI

enum AppSettingsType: CaseIterable, Identifiable{
    case home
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
        case .home: String(localized: "AppSettings.home.title", comment: "About page of the settings")
        case .appeareance: String(localized:"AppSettings.appeareance.title", comment: "Appearence title of the settings")
        case .utilities: String(localized:"Appsettings.utilities.title", comment: "Utilities title in the settings view")
        case .rules: String(localized:"Appsettings.rules.totle", comment: "Rules title in the settings")
        }
    }
    
    var systemImageString:String{
        switch self {
        case .home: "list.and.film"
        case .appeareance: "list.and.film"
        case .utilities: "list.and.film"
        case .rules: "list.and.film"
        }
    }
}

struct SettingsSideBar: View {
    var body: some View {
        List{
            
            ForEach(AppSettingsType.allCases){ setting in
                NavigationLink(value:setting){
                    Label(setting.title, systemImage: setting.systemImageString)
                }
            }

        }
        .navigationTitle("SettingsSideBar")
//#if !os(macOS)
//    .navigationBarTitleDisplayMode(.inline)
//#endif
    }
}

#Preview {
    SettingsSideBar()
}
