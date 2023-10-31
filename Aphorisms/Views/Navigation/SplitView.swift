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
    
    @State private var showingPopover = false
    @State private var showingNewTag = false
    @State private var tagName:String = ""
    
    var body: some View {
        
        NavigationSplitView(columnVisibility: $columnVisibility){
            SidebarView(currentSelection: $selection)
//                #if os(iOS)
//                    .toolbar{
//                        ToolbarItem{ fullMenu }
//                    }
//                #endif
                
        } detail: {
            StackView(selectedSideItem: $selection)
//            #if os(iOS)
//                .toolbar{
//                    ToolbarItem(placement: .navigationBarTrailing){
//                        newQuoteButton
//                    }
//                }
//            #endif
                
        }
        .onChange(of: columnVisibility){ new in
            print(new)
        }
        .onChange(of: selection){ new in
            print(selection)
        }
//        .toolbar{
//            ToolbarItem{ fullMenu }
//        }
        .sheet(isPresented: $showingPopover){
            
                EnterQuoteViewStruct()
            
//                #if os(macOS)
//                .padding()
//                .frame(width:300)
//                #endif
        }
    }
    
    //MARK: - Functions
    func saveTag(){
        print("To implement  SaveTag")
    }
}


// MARK: - Preview
#Preview {
    
    let moc = PersistenceController.preview.container.viewContext
    return
            SplitView(selection: .AllQuotes)
                .environment(\.managedObjectContext, moc)
}


