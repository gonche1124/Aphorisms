//
//  SettingsRules.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/31/23.
//

import SwiftUI
import SwiftData

//struct RegexRule:Identifiable{
//    var id:String
//    var title:String
//    var regexRule:Regex<Any>
//    var description:String
//}


struct SettingsRules: View {
    
    @Environment(\.modelContext) private var modelContext
    
    //@State var ruleModel = DataCleanupModel()
    
    let navTitle = String(localized: "Settigns.Rules.title")
    
    var body: some View {
        
        #if os(macOS)
        VStack(alignment: .center){
            ScrollView(showsIndicators:false){
                GroupBox(label: Text("Author").font(.headline).padding(.bottom, 5)
                         , content: {
                    VStack(alignment: .leading){
                        authorSegment
                            .frame(maxWidth:.infinity, alignment:.leading)
                    }
                   .padding(5)
                })
                
                GroupBox(label: Text("Themes").font(.headline).padding(.bottom, 5)
                         , content: {
                    VStack(alignment: .leading){
                        themesSegment
                            .frame(maxWidth:.infinity, alignment:.leading)
                    }
                    .padding(5)
                })
                .frame(maxWidth:.infinity)
            }
            
            applyRulesButton
                
        }
        .padding()
        #else
        VStack(alignment: .center){
            Form{
                Section("Author"){ authorSegment } //Authors
                Section("Themes"){ themesSegment } //Themes
            }
            applyRulesButton
        }
        #endif
    }
    
    /// Array of Authors.
    var authorSegment:some View{
        Text("Implement")
//        ForEach($ruleModel.authorRules){ $rule in
//            Toggle(isOn: $rule.isActive){
//                Text(rule.title)
//                Text(rule.description)
//            }
//        }
    }
    
    /// Array of rules in Theme
    var themesSegment:some View{
        Text("Implement")
//        ForEach($ruleModel.themeRules){ $rule in
//            Toggle(isOn: $rule.isActive){
//                Text(rule.title)
//                Text(rule.description)
//            }
//        }
    }
    
    ///  Button to aaply rules
    var applyRulesButton: some View {
        Text("Implement")
//        HStack{
//            Spacer()
//            Button(action: { ruleModel.processRules()}
//                                   , label: { Text("Apply rules now") })
//            Spacer()
//        }
//        .padding()
//        .disabled(ruleModel.isCleaningData)
//        .opacity(ruleModel.isCleaningData ? 0 : 1)
//        .overlay{
//            if ruleModel.isCleaningData {
//                //Text("processing")
//                StatusProgressView(status: $ruleModel.progressStatus)
//            }
//        }
    }
}

#Preview {
    
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Quote.self, configurations: config)
    
    NavigationStack{
        SettingsRules()
    }
    .modelContainer(container)
}
