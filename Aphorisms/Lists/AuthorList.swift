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
    
    @State private var searchString = ""
    
    var body: some View {
        List{
            ForEach(authors){ author in
                NavigationLink(value: author){
                    RelationshipCell(author: author)
                        .contextMenu{
                            Button(action: {}, label: {Label.editLabel})
                        }
                }
            }
        }
        .searchable(text: $searchString, prompt: "Search for Author")
        .onChange(of: searchString, perform: updatePredicate)
        .responsiveNavigationTitle("Authors", subtitle: "Showing \(totalQuotesString)")

    }
    
    /// Total quotes formated with commas
    var totalQuotesString:String{
        authors.count.formatted(.number)
    }
    
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(_ searchString:String){
        if searchString.isEmpty {
            authors.nsPredicate = NSPredicate(value: true)
        }else{
            let newPredicate = NSPredicate(format: "name CONTAINS[cd] %@", searchString)
            authors.nsPredicate = newPredicate
        }
    }
}

struct RelationshipCell:View{
    
    @ObservedObject var author:Author
    
    var body: some View{
        LabeledContent{
            Text(author.totalQuotes.formatted(.number))
        } label:{
            Text(author.unwrappedName)
            Text(author.themeList.map{$0.unwrappedName}.formatted(.listWrapped(5)))
        }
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
