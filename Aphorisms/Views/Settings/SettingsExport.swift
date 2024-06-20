//
//  SettingsExportView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/21/23.
//

import SwiftUI
import OSLog
import UniformTypeIdentifiers


struct SettingsExport: View {
    
    //@EnvironmentObject var importer: Importer
    
    /// Export
    @State var exportDocument:JSONDocument?
    @State private var showExport:Bool = false
    
    var body: some View {
        
        GroupBox("Export"){ //ControlGroup????
            //VStack{
                       
            Button(action: {exportQuotes()}, label: {
                    Label("Export All Quotes", systemImage: "square.and.arrow.up.on.square")
            })
           
 
                
                Button(action: {exportQuotes(Quote.favoritePredicate)}, label: {
                    Label("Export Favorite Quotes", systemImage: "square.and.arrow.up.on.square")
                })
           // }
            
            
        }
#warning("Fix")
//        .disabled(importer.isExportingQuotes)
//        .opacity(importer.isExportingQuotes ? 0 : 1)
//        .overlay{
//            if importer.isExportingQuotes {
//                StatusProgressView(status: $importer.progressStatus)
//            }
//        }
       
        //Export File
#warning("Fix")
//        .fileExporter(isPresented: $showExport, document: exportDocument, contentType: .json, defaultFilename: defaultName){ result in
//            switch result {
//                    case .success(let url):
//                        print("Saved to \(url)")
//                    case .failure(let error):
//                        print(error.localizedDescription)
//                    }
//                    
//        }
    }
    
    var defaultName:String{
        "Export\(Date().formatted(date: .abbreviated, time: .omitted)).json"
    }
    
    //uses the filter to fecth quotes, convert them to data and export into a fle chose by theuse
    func exportQuotes(_ filtered:NSPredicate = NSPredicate(value: true)){
#warning("Fix")
//        importer.isExportingQuotes = true
//        
////        defer{
////            importer.isExportingQuotes = false
////        }
//        
//        importer.progressStatus = StatusInfo(title: "Starting the export process")
//        sleep(5)
//        Task{
//            
//            if let quotesData = importer.encodeQuotes(predicate: filtered){
//                let myDocument = JSONDocument(data: quotesData)
//                exportDocument = myDocument
//                showExport = true
//                importer.isExportingQuotes = false
//            }
//        }

    }
}

#warning("Fix preview")
//#Preview {
//    
//    @State var importer = Importer(context: PersistenceController.shared.importerContext)
//    
//    
//    return SettingsExport()
//        .padding()
//        .environmentObject(importer)
//}
