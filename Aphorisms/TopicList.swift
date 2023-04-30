//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct TopicList: View {
    
    let testCases:[Theme] = (1..<100).map{Theme(name: "Theme number \($0)")}
    
    @State private var searchText = ""
    
    var body: some View {
        List{
            ForEach(testCases){ theme in
                NavigationLink(value: theme){
                    Text(theme.name)
                }
            }
        }
        //.searchable(text: $searchText, prompt: "Search for Theme")
        .navigationTitle("Themes")
    }
}

struct TopicList_Previews: PreviewProvider {
    static var previews: some View {
        TopicList()
    }
}
