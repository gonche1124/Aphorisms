//
//  SettingsUtilities.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI

struct SettingsUtilities: View {
    
    @State private var isExporting:Bool = false
    
    var body: some View {
        VStack{
            Text("Utilities")
            GroupBox("Export"){
                Button(action: {
                    exportAndSavequotes()
                }, label: {
                    Text("All Quotes")
                })
                Button(action: {}, label: {
                    Text("Favorite Quotes")
                })
                
                Button("Import 1000"){
                    importQuotes1000()
                }
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Utilities")
        
    }
    
    func exportAndSavequotes(){
        guard let desktopD = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            print("no desktop")
            return
        }
        
        var location:URL = desktopD.appendingPathComponent("exportTest.json")
        let io = Importer()
        if let localData = io.exportAllQuotes(){
            do{
                try localData.write(to: location)
                print("location: \(location.absoluteString)")
            }catch{
                print("cant save: \(error.localizedDescription)")
            }
        }
    }
    
    func importQuotes1000(){
        let io = Importer()
        //background context
        let bgMOC = PersistenceController.shared.container.newBackgroundContext()
        
        //Load dataset from AZQuotes100
        let Azquotes1000 = io.decodeLocalQuotes("AZQuotes1000")
        print("Total:\(Azquotes1000.count)")
        for quote in Azquotes1000{
            let newQ = Quote(fromStruct: quote, in: bgMOC)
            if newQ.author == nil {
                print("\(newQ.author)==\(newQ.quoteText)")//todo: convert to logger
                let a = 1
            }
        }
        
        //Load quotes from WSQuotes100
        let Wsquotes1000 = io.decodeLocalQuotes("WSQuotes1000")
        print("Total:\(Wsquotes1000.count)")
        for quote in Wsquotes1000{
            _ = Quote(fromStruct: quote, in: bgMOC)
        }
        
        let testingFR = Quote.fetchRequest()
        testingFR.predicate = NSPredicate(format: "author == nil")
        let ar1 = try? bgMOC.fetch(testingFR)
        
        
        //Remove Duplicated Authors, merginig its quotes.
        //aamilne
        let dubAuthorNames :[String] = io.duplicates(for: Author.self, keypath: \.unwrappedFuzzy, context: bgMOC)
        let dd = dubAuthorNames.sorted()
        dubAuthorNames.forEach{ name in
            io.mergeAuthors(withName: name, context: bgMOC)
        }
        let ar2 = try? bgMOC.fetch(testingFR)
        
        //Remove Duplicated Themes, mergining its quotes
        let dubThemesNames:[String] = io.duplicates(for: Theme.self, keypath: \.unwrappedFuzzy, context: bgMOC)
        dubThemesNames.forEach{ name in
            io.mergeTheme(withName: name, context: bgMOC)
        }
        
        //Remove Duplicate Tags, merging its quotes
        let dubTagNames:[String] = io.duplicates(for: Tag.self, keypath: \.unwrappedFuzzy, context: bgMOC)
        dubTagNames.forEach{ name in
            io.mergeTag(withName: name, context: bgMOC)
        }
        
        //Remove Duplicated Quotes
        let dubQuotes:[String] = io.duplicates(for: Quote.self, keypath: \.unwrappedFuzzy, context: bgMOC)
        dubQuotes.forEach{ quoteText in
           io.safeMergeQuotes(withText: quoteText, context: bgMOC)
        }
        do{
            try bgMOC.save()
        }catch let error as NSError{
            print("did not save:\(error), \(error.userInfo)")
            print("????")
        }
        
    }
}

#Preview {
    SettingsUtilities()
        .frame(minWidth: 300, minHeight: 400)
}
