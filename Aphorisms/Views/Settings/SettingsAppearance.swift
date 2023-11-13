//
//  SettingsAppearance.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI

struct SettingsAppearance: View {
    
    @AppStorage("showTags") var showTags: Bool = true
    
    private var title:String = String(localized: "Settings.Appeareance.title", comment:"Title in the appearence from the settings pane")
    
    var body: some View {
        Form{
            Text(title)
            Text("Show max ### items for themes for a quote")
            LabeledContent{
                Toggle(isOn: $showTags, label: {
                    Text("Show_Tags")
                })
//                .toggleStyle(.switch)
//                .labelsHidden()
               
            } label: {
                Text("Setting_showBookMark")
                Text("Setting_showBookMark_Description")
            }
        }
        .padding()
      
            .navigationTitle(title)
    }
}

#Preview {
    SettingsAppearance()
}
