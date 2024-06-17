//
//  TabBarNavigationView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 2/10/24.
//

import Foundation
import SwiftUI

struct TabBarNavigationView:View{
    
    @State private var selection :NavItem = .AllQuotes
    
    var body: some View{
        TabView(selection: $selection){
            
            // First Tab
            NavigationStack{
                QuoteList()
            }
            .tabItem {
                Image(systemName:NavItem.AllQuotes.image)
                Text(NavItem.AllQuotes.title)
            }
            .tag(NavItem.AllQuotes)
            
            // Second Tab
            NavigationStack{
                AuthorList()
            }
            .tabItem {
                Image(systemName: NavItem.Authors.image)
                Text(NavItem.Authors.title)
            }
            .tag(NavItem.Authors)
            
            // Third Tab
            NavigationStack{
                TopicList()
            }
            .tabItem {
                Image(systemName: NavItem.Themes.image)
                Text(NavItem.Themes.title)
            }
            .tag(NavItem.Themes)
            
            // Fourth Tab
            NavigationStack{
                Text("Fourth Tab Content")
            }
            .tabItem {
                Image(systemName: NavItem.Tags.image)
                Text(NavItem.Tags.title)
            }
            .tag(NavItem.Tags)
            
            //Search
            NavigationStack{
                Text("Search")
            }
            .tabItem {
                Image(systemName: NavItem.Search.image)
                Text(NavItem.Search.title)
            }
            .tag(NavItem.Search)
        }
    }
}

#warning("Fix preview")
//#Preview {
//    let moc = PersistenceController.preview.container.viewContext
//    let vv = TabBarNavigationView().environment(\.managedObjectContext, moc)
//    
//    return vv
//}
