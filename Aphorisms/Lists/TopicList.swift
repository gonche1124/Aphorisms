//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct TopicList: View {
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)], animation: .default)
    var topics:FetchedResults<Theme>
    
    @State private var searchString = ""
    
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
                }
            }
        }
        .searchable(text: $searchString, prompt: "Search for Theme")
        .onChange(of: searchString, perform: updatePredicate)
        .responsiveNavigationTitle("Themes", subtitle: "Displayig \(totalQuotesString)")

    }
    
    /// Total quotes formated with commas
    var totalQuotesString:String{
        topics.count.formatted(.number)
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
