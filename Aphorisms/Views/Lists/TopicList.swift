//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import SwiftData

struct TopicList: View {
    
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var appModel: AppModel
    
    @Query(sort:\Theme.name, order: .forward) var topics:[Theme]
    
    @State private var searchString = ""
    
    private var title:String = String(localized:"TopicList.Title", comment: "Title for the topic list")
    private var searchPrompt:String = String(localized:"TopicList.searchPrompt",comment: "prompt to for the search bar in the Topic list")
 
    
    var body: some View {
        List{
            
            //Information View with the total visible topics
            #if os(iOS)
            Text(Theme.countOfTotal(in: modelContext, entityList: topics))
                .font(.subheadline)
                .foregroundColor(.secondary)
                .listRowSeparator(.hidden)
            #endif
            
            //All Themes
            ForEach(topics){ theme in
                NavigationLink(value: theme){
                  RelationshipRow(coreEntity: theme)
                }.contextMenu{
                    EntityContextMenu(actionItem: .topic(theme))
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle(title)
        #if os(iOS)
        .searchable(text: $searchString, placement: .navigationBarDrawer, prompt: searchPrompt)
        #else
        .navigationSubtitle("Implement")//(Theme.countOfTotal(in: modelContext, entityList: topics))
        #endif
        .overlay{
            if topics.isEmpty{
                NoContentView<Theme>(searchString: searchString)
            }
        }
        .onChange(of: searchString){
            updatePredicate()
        }
        .navigationDestination(for: Theme.self){ topic in
            QuoteList(predicate: topic.quotesPredicate, title: topic.name)
        }
    }
    
    /// initialier to format the predciate
//    init(){
//        let request = Theme.fetchRequest()
//        request.propertiesToFetch = ["name", "totalQuotes"]
//        request.relationshipKeyPathsForPrefetching = ["quotes.authors"]
//        request.sortDescriptors = [NSSortDescriptor(keyPath: \Theme.name, ascending: true)]
//        request.fetchBatchSize = 100
//        let fr = FetchRequest(fetchRequest: request, animation: .default)
//        self._topics = fr
//    }
    
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(){
#warning("Implement")
//        if searchString.isEmpty {
//            topics.nsPredicate = NSPredicate(value: true)
//        }else{
//            let newPredicate = NSPredicate(format: "name CONTAINS[cd] %@", searchString)
//            topics.nsPredicate = newPredicate
//        }
    }
}


//MARK: - Preview
#warning("Fix Preview")
//#Preview {
//
//    let moc = PersistenceController.preview.container.viewContext
//    
//    return NavigationStack{
//        TopicList()
//            .environment(\.managedObjectContext, moc)
//    }
//    
//}


