//
//  SettingsView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/25/23.
//

import SwiftUI

struct SettingsView: View {
    
    @AppStorage("showMetadata") var showMetadata: Bool = true
    
    var body: some View {
        VStack(alignment: .leading){
            Text("Settings")
                .font(.title)
            Toggle(isOn: $showMetadata.animation(), label: {
                Text("Show Metadata")
            })
            
            
            Text("Remove the Duplicates/Merge")
            Text("iCloud YES/NO")
            Text("Show Theme/Author when coming in from Author/Theme ")
        }
        .padding()
        
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
