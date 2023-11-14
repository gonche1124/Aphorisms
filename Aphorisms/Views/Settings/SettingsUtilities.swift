//
//  SettingsUtilities.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI
import OSLog

struct SettingsUtilities: View {
    
    //env objects
    @EnvironmentObject var updatter: EntitiesUpdatter
    @EnvironmentObject var importer: Importer
    
    @State private var isExporting:Bool = false
    
    @State var filename = "Filename"
    @State var showFileChooser = false
    
//    private var title:String = String(localized:"SettingsUtilities.title", comment: "Title for thre settings pane that shows utilities")
    
    var body: some View {
        VStack{
            Text("title")
            GroupBox("Export"){
                Button(action: {
                    exportAndSavequotes()
                }, label: {
                    Text("All Quotes")
                })
                Button(action: {}, label: {
                    Text("Favorite Quotes")
                })
                
                Button("SettingsUtilities.Import1000"){
                    importQuotes1000()
                }
                Button(action: {
                    showFileChooser.toggle()
                }, label: {
                    Text("")
//                    Text(importer.isImportingQuotes ? String(localized: "ImportButton.Importing", comment:"label for when the button to indicate it is imoprting") : String(localized: "ImportButton.Import Custom", comment: "Import button to indicate action of imoprt quote"))
                    
                })
                .disabled(importer.isImportingQuotes)
                .fileImporter(isPresented: $showFileChooser, allowedContentTypes: [.json]) { result in
                    
                    // no file
                    guard let selectedFile: URL = try? result.get() else { return }
                    importFile(selectedPath: selectedFile)
                }
            }
            if importer.isImportingQuotes {
                StatusProgressView(status: $importer.progressStatus)
                    .padding()
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("title")
        
    }
    
    func exportAndSavequotes(){
        guard let desktopD = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            print("no desktop")
            return
        }
        
        var location:URL = desktopD.appendingPathComponent("exportTest.json")
        let io = Importer(context: PersistenceController.shared.container.newBackgroundContext())
        if let localData = io.exportAllQuotes(){
            do{
                try localData.write(to: location)
                print("location: \(location.absoluteString)")
            }catch{
                print("cant save: \(error.localizedDescription)")
            }
        }
    }
    
    
    func importFile(selectedPath:URL){
        if selectedPath.startAccessingSecurityScopedResource(){
            
            Task{
                do{
                    let bgMOC = PersistenceController.shared.container.newBackgroundContext()
                    bgMOC.undoManager = nil
                    defer { importer.isImportingQuotes = false }
                    try await importer.importFrom(file: selectedPath, using: bgMOC)
                    try bgMOC.save()
                }catch let error as NSError{
                    fatalError("Unresolved error \(error), \(error.userInfo)")
                }
                selectedPath.startAccessingSecurityScopedResource()
            }
        }else {
            Logger.importLogger.debug("No Acces to file: \(selectedPath.relativePath)")
        }
    }
    
    
    func importQuotes1000(){
        //background context
        let bgMOC = PersistenceController.shared.container.newBackgroundContext()
        Task{
            do{
                try await importer.importLocalJSON("AZQuotes1000", using: bgMOC)
                try await importer.importLocalJSON("WSQuotes1000", using: bgMOC)
                try bgMOC.save()
                print("Saved 1000K")
            }catch let error as NSError{
                print("did not save DEMO:\(error), \(error.userInfo)")
            }
        }
    }
}

#Preview {
    
    let container = PersistenceController.preview.container
    @StateObject var importer = Importer(context: container.newBackgroundContext())
    
    return SettingsUtilities()
        .frame(minWidth: 300, minHeight: 400)
        .environmentObject(importer)
}
