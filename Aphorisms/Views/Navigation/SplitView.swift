//
//  ContentView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct SplitView: View {
    
    @State var selection:NavItem? //= .AllQuotes
    
    @State private var columnVisibility = NavigationSplitViewVisibility.automatic
    
    //@State private var showingPopover = false
  
    
    var body: some View {
        
        NavigationSplitView(columnVisibility: $columnVisibility){
            SidebarView(currentSelection: $selection)
        } detail: {
            StackView(selectedSideItem: $selection)
        }
        .onChange(of: columnVisibility){ new in
            print(new)
        }
        .onChange(of: selection){ new in
            print(selection)
        }
//        .sheet(isPresented: $showingPopover){
//                EnterQuoteViewStruct()
//        }
    }

}


// MARK: - Preview
#Preview {
    
    let moc = PersistenceController.preview.container.viewContext
    return
            SplitView(selection: .AllQuotes)
                .environment(\.managedObjectContext, moc)
}


