//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct TopicList: View {
    
    //let testCases:[Theme] = (1..<100).map{Theme(name: "Theme number \($0)")}
    let testCases:[Theme] = Array(Set(mockQuotes.map{$0.theme}))
    
    @State private var searchText = ""
    
    var body: some View {
        List{
            ForEach(testCases){ theme in
                NavigationLink(value: theme){
                    LabeledContent{
                        Text(theme.totalItems.formatted(.number))
                    } label: {
                        Text(theme.name)
                        Text(theme.listOfAuthors.map{$0.name}.formatted(.listWrapped(3)))
                    }
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search for Theme")
        .responsiveNavigationTitle("Themes", subtitle: "Displayig 2675")
    }
}


//MOVE TO ITS OWN FILE: ViewModifier
struct AdjustbleNavigationTwoLineTitle:ViewModifier{
    
    var title:String
    var subtitle:String
    
    func body(content:Content) -> some View {
        content
        #if os(macOS)
            .navigationTitle(title)
            .navigationSubtitle(subtitle)
        #elseif os(iOS)
            .toolbar {
                ToolbarItem(placement: .principal) { //navigationBarLeading, STATTUS
                    VStack(alignment: .center) {
                        Text("Themes")
                            .font(.headline)
                            
                        Text("Showing 345345 themes")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }
        #endif
    }
}

extension View{
    /// Adds a 2 line Navigation title depending on the platform.
    func responsiveNavigationTitle(_ title:String = "", subtitle:String = "")-> some View{
        modifier(AdjustbleNavigationTwoLineTitle(title: title, subtitle: subtitle))
    }
}



struct TopicList_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            TopicList()
        }
        
    }
}
