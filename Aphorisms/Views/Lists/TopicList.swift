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
    //@EnvironmentObject var appModel: AppModel
    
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
                NavigationLink(value:theme){
                    ThemeRow(for: theme)
                }
                .contextMenu{
                    EntityContextMenu(actionItem: .topic(theme))
                }
                
                NavigationLink(value: theme){
                  RelationshipRow(coreEntity: theme)
                }
            }
        }
        //.listStyle(.grouped)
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
        
        .navigationDestination(for: Theme.self){ topic in
            QuoteList(predicate: topic.quotesPredicate, title: topic.name)
        }
    }
    
    /// Filtrerd list based on string.
    var filteredTopics:[Theme] {
        guard !searchString.isEmpty else { return topics}
        return topics.filter{$0.unwrappedFuzzy.localizedStandardContains(searchString)}
    }
    
    /// Displays the total number of authors shown on screen.
    var subtitle:String{
        #warning("Rethink in a more efficient way")
        if topics.count == 0 {
            return ""
        }
        
        if topics.count == filteredTopics.count {
            return "Showing all \(topics.count) authors"
        } else {
            return "Showing \(filteredTopics.count) out of the \(topics.count) authors"
        }
    }
}

//MARK: -
private struct ThemeRow:View{
    
    var topic:Theme
    
    var body:some View{
        LabeledContent{
            Text((topic.total).formatted(.number))
        } label:{
            Text(topic.name)
            Text(topic.authorList.map{$0.name}.formatted(.listWrapped2(5)))
        }
    }
    
    init(for topic: Theme) {
        self.topic = topic
    }
}

//MARK: - Preview
#Preview(traits: .sampleData){
    NavigationStack{
        TopicList()
    }
}




