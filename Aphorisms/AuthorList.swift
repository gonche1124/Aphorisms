//
//  AuthorList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData


struct AuthorList: View {
        
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)])
    var authors:FetchedResults<Author>
    
    @State private var searchText = ""
    
    var body: some View {
        List{
            ForEach(authors){ author in
                NavigationLink(value: author){
                    LabeledContent{
                        Text(author.totalQuotes.formatted(.number))
                    } label:{
                        Text(author.unwrappedName)
                        Text(author.themeList.map{$0.unwrappedName}.formatted(.listWrapped(5)))
                    }
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search for Author")
        .responsiveNavigationTitle("Authors", subtitle: "Showing \(totalQuotesString)")
    }
    
    /// Total quotes formated with commas
    var totalQuotesString:String{
        authors.count.formatted(.number)
    }
}

//MARK: - Preview
struct AuthorList_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            AuthorList()
        }
        .environment(\.managedObjectContext, previewContext)
        
    }
}
