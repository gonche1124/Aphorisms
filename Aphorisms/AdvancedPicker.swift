//
//  AdvancedPicker.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/29/23.
//

import SwiftUI

//TODO: Move into framework
//<Element, Data>: View where Element: Identifiable & CustomStringConvertible, Data:RandomAccessCollection, Data.Element : Hashable
struct AdvancedPicker:  View {
    
    @State var selectionSet:[String] = [] // selection of items //Should elements conform to Identifiable and DATA to Randome Access Collection?
    var posibilitiesList:[String] = (1..<100).map{"\($0)"}
    @State private var showSelectionList:Bool = false //determines if it will show the popover view with the items
    
    
    //Properties
    var labelTitle:String = "Themes"
    
    var body: some View {
        LabeledContent(content: {
            Button(action: {showSelectionList = true}, label: {
                HStack{
                    Spacer()
                    Text("\(selectionSet.count.formatted(.number)) selected items")
                    Image(systemName: "chevron.right")
                }
            })
            
        }, label: {
            Text(labelTitle) // TODO: make this config by the user not as a string but as a View
        })
        .popover(isPresented: $showSelectionList, attachmentAnchor: .rect(.bounds), arrowEdge: .top){
            List{
                ForEach(posibilitiesList, id:\.self ){ item in
                    Button(action: {toggleSelection(item)}, label: {
                        HStack{
                            selectionSet.contains(item) ? Image(systemName: "checkmark.circle.fill") : Image(systemName: "circle")
                            Text("\(item)") //TODO: Make this definable from th outside or parent View
                            //Spacer()
                        }
                        //.tag("HASHABLE") in order to tag the elements of the ForEach should be hashable.
                    })
                    .buttonStyle(.borderless)
                }
            }
        }
    }
    
    // If the item is in the selection then it removes it, otherwise it will add it
    func toggleSelection(_ item: String){
        if selectionSet.contains(item){ //O(n), Available when element of collectoin confroms  to Equatable
            selectionSet.removeAll(where: {$0 == item})
        }else{
            selectionSet.append(item) //O(1)
        }
    }
}

// Convinience Initializer
extension AdvancedPicker {
    
//    init(selectionSet:Binding<[Element]>, ){
//        self._selectionSet = selectionSet
//
//    }
    
}




//struct AdvancedPicker_Previews: PreviewProvider {
//    static var previews: some View {
//        AdvancedPicker(selectionSet: .constant(["a", "b", "c"]))
//    }
//}

