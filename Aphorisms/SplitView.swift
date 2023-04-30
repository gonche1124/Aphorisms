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
            #if os(iOS)
                ToolbarItem(placement: .bottomBar){ //principal (Centrado)
                    AddToolBarButton()
                }
            #else
            ToolbarItem(placement: .primaryAction){ //principal (Centrado)
                AddToolBarButton()
            }
            #endif
        }
       
        //.navigationTitle("Test")
 
    }
}


// MARK: - Preview
struct SplitView_Previews: PreviewProvider {
    static var previews: some View {
       
        SplitView(selection: .AllQuotes)
        
    }
}
