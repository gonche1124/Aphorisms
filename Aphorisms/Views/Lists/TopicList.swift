//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData


struct TopicList: View {
    
    @Environment(\.managedObjectContext) var moc
    @EnvironmentObject var appModel: AppModel
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)], animation: .default)
    var topics:FetchedResults<Theme>
    
    @State private var searchString = ""
    
    private var title:String = String(localized:"TopicList.Title", comment: "Title for the topic list")
    private var searchPrompt:String = String(localized:"TopicList.searchPrompt",comment: "prompt to for the search bar in the Topic list")
 
    
    var body: some View {
        List{
            
            //Information View with the total visible topics
            #if os(iOS)
            Text(subtitleString)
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
        .navigationSubtitle(subtitleString)
        #endif
        .overlay{
            if topics.isEmpty{
                ContentUnavailableView(label: {
                    Label("no results for \(searchString)", systemImage: "magnifyingglass")
                }, description: {
                    Text("Check the spelling, try a new search, or create a new Topic ")
                }, actions: {
                    Button(action: createNewEntity, label: {
                        Label("Create with: \(searchString)", systemImage: "plus")
                    })
                })
            }
        }
        .onChange(of: searchString, perform: updatePredicate)
        //.responsiveNavigationTitle("Themes", subtitle: subtitleString)
        
    }
    
    /// initialier to format the predciate
    init(){
        let request = Theme.fetchRequest()
        request.propertiesToFetch = ["name", "totalQuotes"]
        request.relationshipKeyPathsForPrefetching = ["quotes.authors"]
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Theme.name, ascending: true)]
        request.fetchBatchSize = 100
        let fr = FetchRequest(fetchRequest: request, animation: .default)
        self._topics = fr
    }
    
    /// Shows the current items on screen.
    var subtitleString:String{
        let total = Theme.totalElements(in: moc)//moc.totalThemes
        let totalString = total.formatted(.number)
        if total == topics.count {
            return "Showing all \(totalString)"
        }else{
            return "Showing \(topics.count.formatted(.number)) out of \(totalString)"
        }
    }
    
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(_ searchString:String){
        if searchString.isEmpty {
            topics.nsPredicate = NSPredicate(value: true)
        }else{
            let newPredicate = NSPredicate(format: "name CONTAINS[cd] %@", searchString)
            topics.nsPredicate = newPredicate
        }
    }
    
    /// creates a new entity with the given name on the search field.
    func createNewEntity(){
        let newAuthor = Author(context: moc)
        newAuthor.name = searchString
        appModel.updateEntity = .author(newAuthor)
    }
    
}


//MARK: - Preview
#Preview {
    
    let moc = PersistenceController.preview.container.viewContext
    
    return NavigationStack{
        TopicList()
            .environment(\.managedObjectContext, moc)
    }
    
}


