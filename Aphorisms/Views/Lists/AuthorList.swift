//
//  AuthorList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import SwiftData

//TODO:
//1 - When searching authors and nothing is found, hide the count label and show a no-resulst view


struct AuthorList: View {
    
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var appModel: AppModel
    
    @Query(sort: \Author.name, order:.forward)
    var authors:[Author]
    
    @State private var searchString = ""

    private var title:String = String(localized:"AuthorList.Title")
    private var searchPrompt:String = String(localized:"AuthorList.searchPrompt")
    
    var body: some View {
        List{
            
            //Information View
            #if os(iOS)
            Text(Author.countOfTotal(in: moc, entityList: authors))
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
        
        .navigationSubtitle("To Implement")//(Author.countOfTotal(in: ModelContext, entityList: authors))
        #endif
        .overlay{
            //Empty results
            if authors.isEmpty {
                NoContentView<Author>(searchString: searchString)
            }
        }
        .onChange(of:searchString){
            updatePredicate()
        }
        .navigationDestination(for: Author.self){ author in
            QuoteList(predicate:author.quotesPredicate, title:author.name)
        }
    }
    
    /// initialier to format the predciate
//    init(){
//        let request = Author.fetchRequest()
//        request.propertiesToFetch = ["name", "totalQuotes"]
//        request.relationshipKeyPathsForPrefetching = ["quotes.themes"]
//        request.sortDescriptors = [NSSortDescriptor(keyPath: \Author.name, ascending: false)]
//        request.fetchBatchSize = 100
//        let fr = FetchRequest(fetchRequest: request, animation: .default)
//        self._authors = fr
//    }
        
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(){
        #warning("Update predicate for SwiftData")
//        if searchString.isEmpty {
//            authors.nsPredicate = NSPredicate(value: true)
//        }else{
//            let newPredicate = NSPredicate(format: "name CONTAINS[cd] %@", searchString)
//            authors.nsPredicate = newPredicate
//        }
    }
}

struct RelationshipCell:View{
    
    var author:Author
    
    var body: some View{
        LabeledContent{
            Text((author.quotes?.count ?? 0).formatted(.number))
        } label:{
            Text(author.unwrappedName)
            Text(author.themeList.map{$0.unwrappedName}.formatted(.listWrapped2(5)))
        }
    }
}


//MARK: - Preview
#warning("Fix preview")
//#Preview{
//    let moc = PersistenceController.preview.container.viewContext
//    return NavigationStack{
//                AuthorList()
//            }
//            .environment(\.managedObjectContext, moc)
//}
