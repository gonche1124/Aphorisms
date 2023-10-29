//
//  SettingsAppearance.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI

struct SettingsAppearance: View {
    
    @AppStorage("showTags") var showTags: Bool = true
    
    var body: some View {
        Form{
            Text("Appeareance")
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
      
            .navigationTitle("Appeareance")
    }
}

#Preview {
    SettingsAppearance()
}
