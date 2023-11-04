//
//  SettingsRules.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/31/23.
//

import SwiftUI

struct SettingsRules: View {
    
    @AppStorage("import_author_dash") var importAuthorDash:Bool = false
    @AppStorage("import_author_doubleQuote") var importAuthorDoubleQuote:Bool = false
    @AppStorage("import_author_hasParenthesis") var importAuthorParenthesis:Bool = false
    
    var body: some View {
        
        Toggle(isOn: $importAuthorDash, label: {
            Text("author dash")
        })
        
        Toggle(isOn: $importAuthorDoubleQuote, label: {
            Text("author quote")
        })
        
        Toggle(isOn: $importAuthorParenthesis, label: {
            Text("author quote")
        })
        
        Button(action: {
            updateCoreDataWithRules()
        }, label: {
            Text("Apply rules now")
        })
    }
    
    func updateCoreDataWithRules(){
        
        let tt = Author.fetchRequest()
        tt.predicate = NSPredicate(value:true)
        if let dd = try? RulesModel().bgMOC.fetch(tt){
            dd.forEach{print($0.unwrappedName)}
        }
        
        let RM = RulesModel()
        let lmoc = RM.bgMOC
        
        //starts with dash
        if let regexDash = try? Regex(#"^-"#) {
            RM.applyRegex(regexDash, for: Author.self, updating: \.name, in:lmoc)
        }

        //starts with double quote
        if let regexDQ = try? Regex(#"^\\"#) {
            RM.applyRegex(regexDQ, for: Author.self, updating: \.name, in: lmoc)
        }

        //Ends with double quote
        
        //first word is parenthesis
        if let regexTry = try? Regex(#"^\(.*\)[\, ]*"#) {
            RM.applyRegex(regexTry, for: Author.self, updating: \.name, in:lmoc)
        }

        
        //eventually move to another thread and importer
       
        //starts with double quote
        //first word is parenthesis
        //bible referernce X:X to empty
        //single letters with no dot after
        

        
    }
}

#Preview {
    SettingsRules()
}
