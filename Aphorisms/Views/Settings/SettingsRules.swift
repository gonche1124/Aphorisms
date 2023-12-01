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
    
    @StateObject var ruleModel = DataCleanupModel()
    
    var body: some View {
        VStack{
            ScrollView{
                Form{
                    //Authors
                    Section("Author"){
                        ForEach($ruleModel.authorRules){ $rule in
                            Toggle(isOn: $rule.isActive){
                                Text(rule.title)
                                Text(rule.description)
                            }
                        }
                    }
                    
                    //Themes
                    Section("Themes"){
                        ForEach($ruleModel.themeRules){ $rule in
                            Toggle(isOn: $rule.isActive){
                                Text(rule.title)
                                Text(rule.description)
                            }
                        }
                    }
                }
            }
            
            Button(action: {
                ruleModel.processRules()
            }, label: {
                Text("Apply rules now")
            })
        }
        .padding()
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
