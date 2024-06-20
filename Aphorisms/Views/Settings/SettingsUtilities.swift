//
//  SettingsUtilities.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI
import OSLog
import SwiftData

struct SettingsUtilities: View {
    
    //env objects
    @EnvironmentObject var updatter: AppModel
    //@EnvironmentObject var importer: Importer
    @Environment(\.modelContext) private var modelContext
    
    @State private var isExporting:Bool = false
    
    //@State var filename = "Filename"
    @State var showFileChooser = false
    
    
    var body: some View {
        VStack{
            
            GroupBox("Import"){
                
                Button("SettingsUtilities.Import1000", action: importQuotes1000)
                
                Button(action: {
                    showFileChooser.toggle()
                }, label: {
                    Text(importingString)
                })
                //.disabled(importer.isImportingQuotes)
                
                Button("Settings.Utilities.ImportURL"){}
            }
            .fileImporter(isPresented: $showFileChooser, allowedContentTypes: [.json]) { result in
                
                // no file
                guard let selectedFile: URL = try? result.get() else { return }
                //Import file
                importFile(selectedPath: selectedFile)
            }
            
            SettingsExport()
            
            Spacer()
        }
        .padding()
        .navigationTitle("Settings.Utilities.title")
        
    }
    
    var importingString:String{
        "Fix"
       // importer.isImportingQuotes ? String(localized: "ImportButton.Importing", comment:"label for when the button to indicate it is imoprting") : String(localized: "ImportButton.Import_Custom", comment: "Import button to indicate action of imoprt quote")
    }
    
    
    func importFile(selectedPath:URL){
#warning("Fix")
//        if selectedPath.startAccessingSecurityScopedResource(){
//        //let accessing = url.startAccessingSecurityScopedResource()
//        //    defer {
//        //      if accessing {
//        //        url.stopAccessingSecurityScopedResource()
//        //      }
//        //    }
//            
//            
//            Task{
//                do{
////                    let bgMOC = PersistenceController.shared.container.newBackgroundContext()
////                    bgMOC.undoManager = nil
//                    #warning("Use ModelActor to solve for background contexts")
//                    //https://fatbobman.com/en/posts/concurret-programming-in-swiftdata/
//                    defer { importer.isImportingQuotes = false }
//                    try await importer.importFrom(file: selectedPath, using: modelContext)
//                    //try bgMOC.save()
//                }catch let error as NSError{
//                    fatalError("Unresolved error \(error), \(error.userInfo)")
//                }
//                let result = selectedPath.startAccessingSecurityScopedResource()
//            }
//        }else {
//            Logger.importLogger.debug("No Acces to file: \(selectedPath.relativePath)")
//        }
    }
    
    
    func importQuotes1000(){
        //background context
        //let bgMOC = PersistenceController.shared.container.newBackgroundContext()
#warning("Fix")
//        Task{
//            do{
//                try await importer.importLocalJSON("AZQuotes1000", using: modelContext)
//                try await importer.importLocalJSON("WSQuotes1000", using: modelContext)
//                try modelContext.save()
//                print("Saved 1000K")
//            }catch let error as NSError{
//                print("did not save DEMO:\(error), \(error.userInfo)")
//            }
//        }
    }
}

#warning("Fix preview")
//#Preview {
//    
//    let container = PersistenceController.preview.container
//    @State var importer = Importer(context: container.newBackgroundContext())
//    
//    return SettingsUtilities()
//        .frame(minWidth: 300, minHeight: 400)
//        .environmentObject(importer)
//}
