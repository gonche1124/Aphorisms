//
//  AuthorList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData


struct AuthorList: View {
    
    @Environment(\.managedObjectContext) var managedObjectContext
        
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)])
    var authors:FetchedResults<Author>
    
    @State private var searchString = ""
    @State private var showEditAuthor: EntityEditor<Author>.editorType?
    @State private var confirmDelete:Bool = false
    @State private var deleteAuthor:NSManagedObject? = nil
    
    var body: some View {
        List{
            ForEach(authors){ author in
                NavigationLink(value: author){
                    
                    RelationshipCell(author: author)
                        .contextMenu{
                            Button(action: {showEditAuthor = .update(author)}, label: {Label.editLabel})
                            Button(action: {deleteSelectedAuthor(author: author)}, label: {Label.deleteLabel})
                        }
                }
            }
        }
        .searchable(text: $searchString, prompt: "Search for Author")
        .onChange(of: searchString, perform: updatePredicate)
        .responsiveNavigationTitle("Authors", subtitle: subtitleString)
        .editAuthorItemSheet(present: $showEditAuthor)
        .confirmDeleteAction(isPresenting: $confirmDelete, data: $deleteAuthor)

    }
    
    /// Shows the current items on screen.
    var subtitleString:String{
        let total = managedObjectContext.totalAuthors
        let totalString = total.formatted(.number)
        if total == authors.count {
            return "Showing all \(totalString)"
        }else{
            return "Showing \(authors.count.formatted(.number)) out of \(totalString)"
        }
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
    
    /// Deletes the current author
    func deleteSelectedAuthor(author: Author){
        confirmDelete = true
        deleteAuthor = author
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
