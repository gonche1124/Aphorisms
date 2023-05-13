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
            
                EnterQuoteView()
            
//                #if os(macOS)
//                .padding()
//                .frame(width:300)
//                #endif
        }
        .alert("New Tag", isPresented: $showingNewTag, actions: {
            TextField("Tag name:", text: $tagName)
            Button("Save", action: saveTag)
            Button("Cancel", role: .cancel, action: {})
            
        }, message: {
            Text("Please enter the name of the new Tag")
        })
    }
    
    //MARK: - Support Views
    
    var fullMenu: some View{
        Menu{
            newQuoteButton
            newTagButton
        } label: {
            Label("Sort", systemImage: "plus")
        }
    }
    
    /// Button thet shows a modal for a new quote.
    var newQuoteButton:some View{
        Button(action: { showingPopover.toggle()} ){
            Label("Add Quote", systemImage: "plus")
        }
    }
    
    var newTagButton: some View{
        Button(action: { showingNewTag.toggle()} ){
            Label("Add Tag", systemImage: "plus")
        }
    }
    
    //MARK: - Functions
    func saveTag(){
        print("To implement  SaveTag")
    }
}


// MARK: - Preview
struct SplitView_Previews: PreviewProvider {
    static var previews: some View {
     
        SplitView(selection: .AllQuotes)
            .environment(\.managedObjectContext, previewContext)
      
       
    }
}


