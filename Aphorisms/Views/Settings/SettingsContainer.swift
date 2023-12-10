//
//  SettingsContainer.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI

struct SettingsContainer: View {
    
    @State private var visibility: NavigationSplitViewVisibility = .doubleColumn
    
    var body: some View {
        NavigationSplitView(columnVisibility: $visibility){
            SettingsSideBar()
                .navigationDestination(for: AppSettingsType.self){ settingItem in
                    Group{
                        switch settingItem {
                        case .appeareance:
                            SettingsAppearance()
                        case .about:
                            SettingsAbout()
                        case .utilities:
                            SettingsUtilities()
                        case .rules:
                            SettingsRules()
                        }
                    }
                    //.padding()
                    #if os(macOS)
                    .toolbar(.hidden, for: .windowToolbar)
                    #endif
                }
        } detail: {
            Text("Settings.NoItemSelected", comment:"view showed in the settings container when nothing is selected")
            #if os(macOS)
                .toolbar(.hidden, for: .windowToolbar)
            #endif
        }
    }
}

#Preview {
    SettingsContainer()
}
