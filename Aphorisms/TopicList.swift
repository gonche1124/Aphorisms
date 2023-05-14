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
    
    @State private var searchText = ""
    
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
        .searchable(text: $searchText, prompt: "Search for Theme"){
            ForEach(topics){ result in
                Text("Are you looking for \(result.unwrappedName)").searchCompletion(result.unwrappedName)
            }
        }
        .responsiveNavigationTitle("Themes", subtitle: "Displayig \(totalQuotesString)")
    }
    
    /// Total quotes formated with commas
    var totalQuotesString:String{
        topics.count.formatted(.number)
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
