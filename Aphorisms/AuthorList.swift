//
//  AuthorList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct AuthorList: View {
    
    let testCases:[Author] = (1..<100).map{Author(name: "\($0)")}
    
    @State private var searchText = ""
    
    var body: some View {
        List{
            ForEach(testCases){ author in
                NavigationLink(value: author){
                    Text("Author number: \(author.name)")
                }
            }
        }
        //.searchable(text: $searchText, prompt: "Search for Author")
        .navigationTitle("Authors")
    }
}

struct AuthorList_Previews: PreviewProvider {
    static var previews: some View {
        AuthorList()
    }
}
