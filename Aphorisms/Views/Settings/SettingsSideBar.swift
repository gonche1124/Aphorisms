//
//  SettingsSideBar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/21/23.
//

import SwiftUI

enum AppSettingsType:String{
    case home
    case appeareance
    case utilities
    case rules
}

extension AppSettingsType{
    var localizedString:LocalizedStringKey{
        switch self {
        case .home: "Settings_home"
        case .appeareance: "Settings_appeareance"
        case .utilities: "Settings_utilities"
        case .rules: "settings_rules"
        }
    }
}

struct SettingsSideBar: View {
    var body: some View {
        List{
            NavigationLink(value: AppSettingsType.home){
                Label(AppSettingsType.home.localizedString, systemImage: "list.and.film")
            }
            NavigationLink(value: AppSettingsType.appeareance){
                Label(AppSettingsType.appeareance.localizedString, systemImage: "list.and.film")
            }
            NavigationLink(value: AppSettingsType.utilities){
                Label(AppSettingsType.utilities.localizedString, systemImage: "list.and.film")
            }
            NavigationLink(value: AppSettingsType.rules){
                Label(AppSettingsType.rules.localizedString, systemImage: "list.and.film")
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
