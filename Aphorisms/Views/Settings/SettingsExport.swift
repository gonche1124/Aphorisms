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
    
    @EnvironmentObject var importer: Importer
    
    @State var exportDocument:JSONDocument?
    @State private var showExport:Bool = false
    
    var body: some View {
        
        GroupBox("Export"){ //ControlGroup????
            
            Button(action: {exportQuotes()}, label: {
                Label("Export All Quotes", systemImage: "square.and.arrow.up.on.square")
            })
            
            Button(action: {exportQuotes(Quote.favoritePredicate)}, label: {
                Label("Export Favorite Quotes", systemImage: "square.and.arrow.up.on.square")
            })
            
        }
        .disabled(importer.isExportingQuotes)
        .overlay{
            if importer.isExportingQuotes {
                Text("aaaa")
                //StatusProgressView(status: $importer.progressStatus)
            }
        }
       
        
        .fileExporter(isPresented: $showExport, document: exportDocument, contentType: .json, defaultFilename: defaultName){ result in
            switch result {
                    case .success(let url):
                        print("Saved to \(url)")
                    case .failure(let error):
                        print(error.localizedDescription)
                    }
        }
    }
    
    var defaultName:String{
        "Export\(Date().formatted(date: .abbreviated, time: .omitted)).json"
    }
    
    //uses the filter to fecth quotes, convert them to data and export into a fle chose by theuse
    func exportQuotes(_ filtered:NSPredicate = NSPredicate(value: true)){
        importer.isExportingQuotes = true
        
        defer{
            importer.isExportingQuotes = false
        }
        
        importer.progressStatus = StatusInfo(title: "Exporting quotes")
        sleep(5)
        Task{
            
            if let quotesData = importer.encodeQuotes(predicate: filtered){
                let myDocument = JSONDocument(data: quotesData)
                exportDocument = myDocument
                showExport = true
            }
        }

    }
}

//#Preview {
//    SettingsExport()
//        .padding()
//}
