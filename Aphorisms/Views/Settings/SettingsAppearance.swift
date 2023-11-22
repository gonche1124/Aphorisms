//
//  SettingsAppearance.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI

struct SettingsAppearance: View {
    
    @AppStorage("showTags") var showTags: Bool = true
    @AppStorage("maxElementsList") var maxElementsList: Int = 3
    
    
    var body: some View {
        Form{
            Text("")
            Text("Show max ### items for themes for a quote")
            TextField("Double",value: $maxElementsList,format: .number)
            LabeledContent{
                Toggle(isOn: $showTags, label: {
                    Text("Show_Tags")
                })
//                .toggleStyle(.switch)
//                .labelsHidden()
               
            } label: {
                Text("m")
                //Text("Setting_showBookMark")
                //Text("Setting_showBookMark_Description")
            }
        }
        .padding()
      
            .navigationTitle("")
    }
}

#Preview {
    SettingsAppearance()
}
