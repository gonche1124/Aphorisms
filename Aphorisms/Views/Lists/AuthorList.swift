//
//  AuthorList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData

//TODO:
//1 - When searching authors and nothing is found, hide the count label and show a no-resulst view


struct AuthorList: View {
    
    @Environment(\.managedObjectContext) var managedObjectContext
    @EnvironmentObject var updatter: AppModel
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)])
    var authors:FetchedResults<Author>
    
    @State private var searchString = ""

    private var title:String = String(localized:"AuthorList.Title", comment: "Title for the author list")
    private var searchPrompt:String = String(localized:"AuthorList.searchPrompt",comment: "prompt to for the search bar in the Author list")
    
    var body: some View {
        List{
            
            //Information View
            #if os(iOS)
            Text(subtitleString)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .listRowSeparator(.hidden)
            #endif
            
            //All Authors
            ForEach(authors){ author in
                NavigationLink(value: author){
                    RelationshipRow(coreEntity: author)
                        .contextMenu{
                            EntityContextMenu(actionItem: .author(author))
                        }
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle(title)
        #if os(iOS)
        .searchable(text: $searchString, placement: .navigationBarDrawer, prompt: searchPrompt)
        #else
        .navigationSubtitle(subtitleString)
        #endif
        .onChange(of: searchString, perform: updatePredicate)
        //.responsiveNavigationTitle("Themes", subtitle: subtitleString)
       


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
}

struct RelationshipCell:View{
    
    @ObservedObject var author:Author
    
    var body: some View{
        LabeledContent{
            Text(author.totalQuotes.formatted(.number))
        } label:{
            Text(author.unwrappedName)
            Text(author.themeList.map{$0.unwrappedName}.formatted(.listWrapped2(5)))
        }
    }
}


//MARK: - Preview
#Preview{
    let moc = PersistenceController.preview.container.viewContext
    return NavigationStack{
                AuthorList()
            }
            .environment(\.managedObjectContext, moc)
}
