//
//  SettingsUtilities.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI

struct SettingsUtilities: View {
    var body: some View {
        VStack{
            Text("Utilities")
            GroupBox("Export"){
                Button(action: {}, label: {
                    Text("All Quotes")
                })
                Button(action: {}, label: {
                    Text("Favorite Quotes")
                })
            }
            Spacer()
        }
        .padding()
        
            .navigationTitle("Utilities")
    }
}

#Preview {
    SettingsUtilities()
        .frame(minWidth: 300, minHeight: 400)
}
