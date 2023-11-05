//
//  SettingsUtilities.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI
import OSLog

struct SettingsUtilities: View {
    
    @State private var isExporting:Bool = false
    
    @State var filename = "Filename"
    @State var showFileChooser = false
    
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
                
                Button("Import custom"){
                    showFileChooser.toggle()
                }
                .fileImporter(isPresented: $showFileChooser, allowedContentTypes: [.json]) { result in
                    //import gfile
                    
                    // no file
                    guard let selectedFile: URL = try? result.get() else {
                        return
                    }
                        
                    print("selected file path is: \(selectedFile.relativePath)")
                    let io = Importer()
                    let bgMOC = PersistenceController.shared.container.newBackgroundContext()
                    
                        Task{
                            if selectedFile.startAccessingSecurityScopedResource() {
                                
                                defer { selectedFile.stopAccessingSecurityScopedResource() }
                                do{
                                    let quoteArray = try await io.decodeQuotesFrom(selectedFile)
                                    selectedFile.stopAccessingSecurityScopedResource()
                                    for quote in quoteArray{
                                        _ = Quote(fromStruct: quote, in:bgMOC)
                                    }
                                    io.mergeDuplicates(in: bgMOC)
                                    //TODO:
                                    //Add merge authors
                                    try bgMOC.save()
                                }catch{
                                    let nsError = error as NSError
                                    fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
                                }
                                
                            }else {
                                Logger.importLogger.debug("No Acces to file: \(selectedFile.relativePath)")
                            }
                        }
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
        //background context
        let backgroundContext = PersistenceController.shared.container.newBackgroundContext()
        let io = Importer()
        
        do{
            try io.importLocalJSON("AZQuotes1000", using: backgroundContext)
            try io.importLocalJSON("WSQuotes1000", using: backgroundContext)
            
            io.mergeDuplicates(in: backgroundContext)
            
            try backgroundContext.save()
            print("Saved 1000K")
        }catch let error as NSError{
            print("did not save DEMO:\(error), \(error.userInfo)")
           
        }
    }
}

#Preview {
    SettingsUtilities()
        .frame(minWidth: 300, minHeight: 400)
}
