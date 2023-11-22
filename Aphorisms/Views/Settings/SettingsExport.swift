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
    
    @State private var shareURL:URL = URL(string:"https://apple.com")!
    @State var exportDocument:JSONDocument?
    
    @State private var presentExport:Bool = false
    
    var body: some View {
        
        GroupBox("Export"){
            Button(action: {
               // exportAndSavequotes()
                exportAllQQ()
            }, label: {
                Text("Export All Quotes")
            })
            Button(action: {}, label: {
                Text("Export All Favorite Quotes")
            })
        }
        .fileExporter(isPresented: $presentExport, document: exportDocument, contentType: .json, defaultFilename: defaultFileName){ result in
            switch result {
                    case .success(let url):
                        print("Saved to \(url)")
                    case .failure(let error):
                        print(error.localizedDescription)
                    }
        }
        
//        if importer.isImportingQuotes {
//            StatusProgressView(status: $importer.progressStatus)
//                .padding()
//        }
    }
    
    var defaultFileName:String{
        "Export\(Date().formatted(date: .abbreviated, time: .omitted)).json"
    }
    
    func exportAllQQ(){
        if let quotesData = importer.exportAllQuotes(){
            let myDocument = JSONDocument(data: quotesData)
            exportDocument = myDocument
            presentExport = true
        }
    }
    
    func exportQuotesToFile(){
        //Get quotes
        do{
            if let quotesData = importer.exportAllQuotes(){
                if let jsonString = String(data: quotesData, encoding: .utf32){
                    if let tempURL = FileManager.default.urls(for: .desktopDirectory, in: .userDomainMask).first {
                        let pathURL = tempURL.appending(component: "Export\(Date().formatted(date: .complete, time: .omitted)).json")
                        
                        try jsonString.write(to: pathURL, atomically: true, encoding: .utf32)
                        //shareURL = pathURL
                        //presentShareSheet.toggle()
                    }
                }
            }
        }catch{
            print(error.localizedDescription)
        }
        
    }
    
    func deleteTempFile(){
        do{
            try FileManager.default.removeItem(at: shareURL)
            Logger.importLogger.info("removed the temp file at: \(shareURL.absoluteString)")
        }catch{
            
        }
    }
    
    func exportAndSavequotes(){
        guard let desktopD = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            print("no desktop")
            return
        }
        
        let location:URL = desktopD.appendingPathComponent("exportTest.json")
        //let io = Importer(context: PersistenceController.shared.container.newBackgroundContext())
        if let localData = importer.exportAllQuotes(){
            do{
                try localData.write(to: location)
                print("location: \(location.absoluteString)")
            }catch{
                print("cant save: \(error.localizedDescription)")
            }
        }
    }
    
}

#Preview {
    SettingsExport()
}
