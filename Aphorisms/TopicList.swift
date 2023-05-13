//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct TopicList: View {
    
    //let testCases:[Theme] = (1..<100).map{Theme(name: "Theme number \($0)")}
    let testCases:[ThemeStruct] = Array(Set(mockQuotes.map{$0.theme}))
    
    @State private var searchText = ""
    
    var body: some View {
        List{
            ForEach(testCases){ theme in
                NavigationLink(value: theme){
                    LabeledContent{
                        Text(theme.totalItems.formatted(.number))
                    } label: {
                        Text(theme.name)
                        Text(theme.listOfAuthors.map{$0.name}.formatted(.listWrapped(3)))
                    }
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search for Theme")
        .responsiveNavigationTitle("Themes", subtitle: "Displayig 2675")
    }
}






struct TopicList_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            TopicList()
        }
        
    }
}
