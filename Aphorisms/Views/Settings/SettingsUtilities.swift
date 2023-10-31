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
                
                Button("Import 500"){
                    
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
}

#Preview {
    SettingsUtilities()
        .frame(minWidth: 300, minHeight: 400)
}
