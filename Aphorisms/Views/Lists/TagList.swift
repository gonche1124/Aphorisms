//
//  TagList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 2/11/24.
//

import SwiftUI
import SwiftData

struct TagList: View {
    
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var appModel: AppModel
    
    @Query(sort:\Tag.name, order:.forward) var tags:[Tag]

    
    @State private var searchString = ""
    
    private var title:String = String(localized:"TagList.Title", comment: "Title for the tag list")
    private var searchPrompt:String = String(localized:"TagList.searchPrompt",comment: "prompt to for the search bar in the Tag list")
    
    
    var body: some View {
        List{
            //Information View with the total visible topics
            #if os(iOS)
            Text(Tag.countOfTotal(in: moc, entityList: tags))
                .font(.subheadline)
                .foregroundColor(.secondary)
                .listRowSeparator(.hidden)
            #endif
            
            //All Themes
            ForEach(tags){ tag in
                NavigationLink(value: tag){
                  RelationshipRow(coreEntity: tag)
                }.contextMenu{
                    EntityContextMenu(actionItem: .tag(tag))
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle(title)
        #if os(iOS)
        .searchable(text: $searchString, placement: .navigationBarDrawer, prompt: searchPrompt)
        #else
        .navigationSubtitle("Implement")//(Tag.countOfTotal(in: modelContext, entityList: tags))
        #endif
        .overlay{
            if tags.isEmpty{
                NoContentView<Tag>(searchString: searchString)
            }
        }
        .onChange(of: searchString){
            updatePredicate()
        }
        .navigationDestination(for: Theme.self){ topic in
            QuoteList(predicate:topic.quotesPredicate, title: topic.unwrappedName)
        }
    }
    
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(){
#warning("Implement")
//        if searchString.isEmpty {
//            tags.nsPredicate = NSPredicate(value: true)
//        }else{
//            let newPredicate = NSPredicate(format: "name CONTAINS[cd] %@", searchString)
//            tags.nsPredicate = newPredicate
//        }
    }
}

#warning("Fix preview")
//#Preview {
//    let moc = PersistenceController.preview.container.viewContext
//    
//    return NavigationStack{
//        TagList()
//            .environment(\.managedObjectContext, moc)
//    }
//    
//}
