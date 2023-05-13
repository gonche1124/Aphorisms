//
//  AuthorList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI


struct AuthorList: View {
    
    let testCases:[AuthorStruct] = Array(Set(mockQuotes.map{$0.author}))
    
    @State private var searchText = ""
    
    var body: some View {
        List{
            ForEach(testCases){ author in
                NavigationLink(value: author){
                    LabeledContent{
                        Text(author.totalItems.formatted(.number))
                    } label:{
                        Text(author.name + "B")
                        Text(author.listOfThemes.map{$0.name}.formatted(.listWrapped(3)))
                    }
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search for Author")
        .responsiveNavigationTitle("Authors", subtitle: "Showing 34454")
    }
}

//MARK: - Preview
struct AuthorList_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            AuthorList()
        }
        
    }
}
