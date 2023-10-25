//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData

struct TopicList: View {
    
    @Environment(\.managedObjectContext) var managedObjectContext
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)], animation: .default)
    var topics:FetchedResults<Theme>
    
    @State private var searchString = ""
    @State private var showEditTopic: EntityEditor<Theme>.editorType?
    @State private var confirmDelete:Bool = false
    @State private var deleteTheme:NSManagedObject? = nil
    
    var body: some View {
        List{
            ForEach(topics){ theme in
                NavigationLink(value: theme){
                    LabeledContent{
                        Text(theme.totalQuotes.formatted(.number))
                    } label: {
                        Text(theme.unwrappedName)
                        Text(theme.authorList.map{$0.unwrappedName}.formatted(.listWrapped(5)))
                    }
                }.contextMenu{
                    Button(action: {showEditTopic = .update(theme)}, label: {Label.editLabel})
                    Button(action: {deleteSelectedTheme(topic: theme)}, label: {Label.deleteLabel})
                }
            }
        }
        .searchable(text: $searchString, prompt: "Search for Theme")
        .onChange(of: searchString, perform: updatePredicate)
        .responsiveNavigationTitle("Themes", subtitle: subtitleString)
        .editThemeItemSheet(present: $showEditTopic)
        .confirmDeleteAction(isPresenting: $confirmDelete, data: $deleteTheme)

    }
    
    /// Shows the current items on screen.
    var subtitleString:String{
        let total = managedObjectContext.totalThemes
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
    
    /// Sets the triggers
    func deleteSelectedTheme(topic:Theme){
        self.confirmDelete = true
        self.deleteTheme = topic
    }
    
}





//MARK: - Preview
struct TopicList_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            TopicList()
        }
        .environment(\.managedObjectContext, previewContext)
        
    }
}
