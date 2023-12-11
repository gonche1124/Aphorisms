//
//  SettingsAppearance.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI

enum SortValueAuthor:String,CaseIterable, Identifiable{
    case name, totalQuotes, totalThemes, oldest, newest
    
    var id:Self{
        self
    }
}

enum SortValueTheme:String,CaseIterable, Identifiable{
    case name, totalQuotes, totalAuthors, oldest, newest
    
    var id:Self{
        self
    }
}

enum SortValueTag:String,CaseIterable, Identifiable{
    case name, totalQuotes, totalThemes,totalAuthors, oldest, newest
    
    var id:Self{
        self
    }
}

enum SortDirection:String, CaseIterable, Identifiable{
    case ascending, descending
    
    var id:Self{
        self
    }
}

struct AppSettingsSortDescriptor{
    var sortKey:String
    var sortOrder:SortOrder
}

struct AppSettingsTest{
    var keySort:SortValueAuthor
    var direction:SortOrder
}

//authors.sortDescriptors = [SortDescriptor(\.name, order:.reverse)]

struct SettingsAppearance: View {
    
    @AppStorage("showTags") var showTags: Bool = true
    @AppStorage("maxElementsList") var maxElementsList: Int = 3
    //@AppStorage("authorS") var authorS:SortDescriptor
    
    @State var authorSortingValue:SortValueAuthor = .name
    @State var authorDirection:SortDirection = .ascending
    
    @State var themeSortigValue:SortValueTheme = .name
    @State var themeDirection:SortDirection = .ascending
    
    @State var tagSortingValue:SortValueTag = .name
    @State var tagDirection: SortDirection = .ascending
    
    var body: some View {
        Form{
            //Author Sort
            Picker("Author Sort", selection: $authorSortingValue){
                ForEach(SortValueAuthor.allCases){
                    Text($0.rawValue)
                }
            }
            Picker("", selection: $authorDirection){
                ForEach(SortDirection.allCases){
                    Text($0.rawValue)
                }
            }.pickerStyle(.segmented)
            
            //Theme Sort
            Picker("Theme Sort", selection: $themeSortigValue){
                ForEach(SortValueTheme.allCases){
                    Text($0.rawValue)
                }
            }
            Picker("", selection: $themeDirection){
                ForEach(SortDirection.allCases){
                    Text($0.rawValue)
                }
            }.pickerStyle(.segmented)
            
            //tag Sort
            Picker("Tag Sort", selection: $tagSortingValue){
                ForEach(SortValueTag.allCases){
                    Text($0.rawValue)
                }
            }
            Picker("", selection: $tagDirection){
                ForEach(SortDirection.allCases){
                    Text($0.rawValue)
                }
            }.pickerStyle(.segmented)
            
            
            
            Text("Show max ### items for themes for a quote")
            TextField("Double",value: $maxElementsList,format: .number)
            LabeledContent{
                Toggle(isOn: $showTags, label: {
                    Text("Show_Tags")
                })

               
            } label: {
                Text("m")
            }
        }
        .padding()
      
            .navigationTitle("")
    }
}

#Preview {
    NavigationStack{
        SettingsAppearance()
    }
  
}
