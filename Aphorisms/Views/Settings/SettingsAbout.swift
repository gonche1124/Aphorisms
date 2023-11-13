//
//  SettingsAbout.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI

struct SettingsAbout: View {
    
    var navTitle:String = String(localized: "Settings.About", comment:"Title for the about settings pane")
    
    var body: some View {
        Text("About")
            .navigationTitle(navTitle)
            
        
    }
}

#Preview {
    SettingsAbout()
        .frame(width: 200, height: 200)
}
