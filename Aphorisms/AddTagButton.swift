//
//  AddTagButton.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/5/23.
//

import SwiftUI

struct AddTagButton: View {
    
    @State private var showDialog:Bool = false
    @State private var tagName:String = ""
    
    var body: some View {
        Button(action: { showDialog.toggle()} ){
            Label("Add Tag", systemImage: "plus.circle")
                //.imageScale(.large)
        }
        //.border(.red)
        .alert("New Tag", isPresented: $showDialog, actions: {
            TextField("Username", text: $tagName)
            Button("Save", action: saveTag)
            Button("Cancel", role: .cancel, action: {})
            
        }, message: {
            Text("Please enter the name of the new Tag")
        })
    }
    
    //MARK: - Functions
    func saveTag(){
        print("To implement  SaveTag")
    }
}

struct AddTagButton_Previews: PreviewProvider {
    static var previews: some View {
        AddTagButton()
    }
}

//struct AddToolBarButton: View {
//
//    @State private var showingPopover = false
//
//    var body: some View {
//        Button(action: { showingPopover.toggle()} ){
//            Label("Add Quote", systemImage: "plus")
//        }
//        .popover(isPresented: $showingPopover){
//                SingleQuoteView()
//            #if os(macOS)
//                .padding()
//                    .frame(width:300)
//            #endif
//                //.frame(width:300, height: 350)
//        }
//    }
//}
