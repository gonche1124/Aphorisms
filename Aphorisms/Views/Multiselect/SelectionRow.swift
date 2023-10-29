//
//  SelectionRow.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/24/23.
//

import SwiftUI
import CoreData

/// Row view used to select and unselect  an entity
//struct SelectionRow<Content:View>: View {
//    
//    /// Determines the state of the row
//    @State var isSelected:Bool
//    
//    /// View that will be displayed in the label
//    let content:Content
//    
//    ///Optional action for the Toggle.
//    let onToggle: (() -> Void)?// = nil
//    
//    var body: some View {
//        Button(action: {toggleAndExecute()}, label: {
//            Label(
//                title: { content },
//                icon: { Image(systemName: isSelected ? "checkmark.circle.fill" : "circle") }
//            )
//        })
//        .buttonStyle(.borderless)
//        //.padding(.horizontal)
//        
//    }
//    
//    ///toggles the view and executes the onToggle call
//    func toggleAndExecute(){
//        isSelected.toggle()
//        onToggle?()
//    }
//}

//Mark: - Initializer
//extension SelectionRow{
//    
//    ///Defaults to empty nonaction and false
//    init() where Content == EmptyView  {
//        self.content = EmptyView()
//        self.onToggle = nil
//        self._isSelected = State(initialValue: false)
//    }
//    
//    /// Initializes a selection row
//    /// - Parameters:
//    ///   - state: a boolean value that determines the initial state of the row.
//    ///   - content: The view to display next to the selection circle.
//    ///   - clickAction: action to execute after toggling the state.
//    init(_ state:Bool, @ViewBuilder content: @escaping ()->Content, clickAction:@escaping ()->()){
//        self.content = content()
//        self.onToggle = clickAction
//        self._isSelected = State(initialValue: state)
//       
//    }
//}

struct SelectionRow:View{
    
    let title:String
    //@ObservedObject var item:T
    var selectionState:Bool
    let onToggle: () -> Void
    //private let title:String
    
    var body: some View {
        Button(action: {onToggle()}
               , label: {
            Label(
                title: { Text(title) },
                icon: { Image(systemName: selectionState ? "checkmark.circle.fill" : "circle") }
            )
        })
        .buttonStyle(.borderless)
    }
    
//    init(item: NSManagedObject & Unwrappable, selectionState: Bool, onToggle: @escaping () -> Void) {
//        self.item = item
//        self.selectionState = selectionState
//        self.onToggle = onToggle
//    }
}

extension SelectionRow{
    
    init(_ item: String, state:Bool, onToggle: @escaping () -> Void) {
        //self.item = item
        self.selectionState = state
        self.onToggle = onToggle
        self.title = item//item.unwrappedName
    }
}
    
//#Preview {
//    Group{
//        SelectionRow()
//        //SelectionRow(isSelected: true, content: {Text("Wow")}, onToggle: {})
//        
//        //SelectionRow(isSelected: true)
//    }
//   
//}
