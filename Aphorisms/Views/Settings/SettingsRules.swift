//
//  SettingsRules.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/31/23.
//

import SwiftUI

struct SettingsRules: View {
    
    @AppStorage("import_author_") var importAuthorRules:Bool = false
    
    var body: some View {
        Toggle(isOn: $importAuthorRules, label: {
            Text("author")
        })
        
        Button(action: {
            
        }, label: {
            Text("Apply rules now")
        })
    }
    
    func updateCoreDataWithRules(){
        //eventually move to another thread and importer
        //starts with dash
        //starts with double quote
        //first word is parenthesis
        //bible referernce X:X to empty
        //single letters with no dot after
    }
}

#Preview {
    SettingsRules()
}
