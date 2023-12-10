//
//  SettingsSideBar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/21/23.
//

import SwiftUI



struct SettingsSideBar: View {
    var body: some View {
        List{
            ForEach(AppSettingsType.allCases){ setting in
                NavigationLink(value:setting){
                    Label(setting.title, systemImage: setting.systemImageString)
                }
            }
        }
        .navigationTitle("SettingsSideBar.title")
    }
}

#Preview {
    NavigationStack{
        SettingsSideBar()
    }
}
