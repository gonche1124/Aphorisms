//
//  SettingsRules.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/31/23.
//

import SwiftUI
import CoreData

//struct RegexRule:Identifiable{
//    var id:String
//    var title:String
//    var regexRule:Regex<Any>
//    var description:String
//}


struct SettingsRules: View {
    
    @Environment(\.managedObjectContext) var context
    
//    @AppStorage("Rule_author_startsWithDash") var importAuthorDash:Bool = false
//    @AppStorage("import_author_doubleQuote") var importAuthorDoubleQuote:Bool = false
//    @AppStorage("import_author_hasParenthesis") var importAuthorParenthesis:Bool = false
    
    @StateObject var ruleModel = DataCleanupModel()
    
    var body: some View {
        
        Form{
            Section("Author"){
                ForEach($ruleModel.authorRules){ $rule in
                    Toggle(isOn: $rule.isActive){
                        Text(rule.title)
                        Text(rule.description)
                    }
                }
            }
        }
        
           
            Button(action: {
                updateCoreData2()
            }, label: {
                Text("Apply rules now")
            })
            
            Button("ForTesting"){
                testingFunction()
            }
        
    }
    
    func updateCoreData2(){
        ruleModel.processRules()
        
    }
    
    func updateCoreDataWithRules(){
        
        let tt = Author.fetchRequest()
        tt.predicate = NSPredicate(value:true)
        if let dd = try? DataCleanupModel().bgMOC.fetch(tt){
            dd.forEach{print($0.unwrappedName)}
        }
        
        let RM = DataCleanupModel()
        let lmoc = RM.bgMOC
        
        //starts with dash
        if let regexDash = try? Regex(#"^-"#) {
            RM.applyRegex(regexDash, for: Author.self, updating: \.name, in:lmoc)
        }

        //starts with double quote
        if let regexDQ = try? Regex(#"^\\""#) {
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
    
    func testingFunction(){
        //Prints all themes:
        //TODO: FetchRequets gives errors!
        let fr = NSFetchRequest<Theme>(entityName: "Theme")//Theme.fetchRequest()
        fr.sortDescriptors = [NSSortDescriptor(key: "name", ascending: true)]
        let results = try? context.fetch(fr)
        let out = results?.compactMap{$0.name ?? ""}
        print(out)
    }
}

#Preview {
    SettingsRules()
        .padding()
}
