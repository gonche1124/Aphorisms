//
//  ContentView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct SplitView: View {
    
    @State var selection:NavItem? = nil
    
    
    
    var body: some View {
        
        NavigationSplitView(sidebar: {
            SidebarView(currentSelection: $selection)
        }, detail: {
            StackView(selectedSideItem: $selection)
                
        })
        .toolbar{
            ToolbarItem(placement: .primaryAction){
//                Button(action: { print("")} ){
//                    Label("Add Quote", systemImage: "plus")
//                }
                AddToolBarButton()
            }
        }
    }
}


// MARK: - Preview
struct SplitView_Previews: PreviewProvider {
    static var previews: some View {
       
        SplitView(selection: .AllQuotes)
        
    }
}
