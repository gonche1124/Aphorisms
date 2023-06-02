//
//  AdvancedPicker.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/29/23.
//

import SwiftUI

//Leverage this to make it work accross any type.
protocol AdvancedPickerRepresentable{
    var listView:String{ get }
}

//TODO: Think how to recycle
extension Theme:AdvancedPickerRepresentable{
    var listView: String {
        unwrappedName
    }
}

extension ThemeStruct:AdvancedPickerRepresentable{
    var listView: String {
        self.name
    }
}

//TODO: Move into framework
//TODO: isEmpty for Selection should exclude ""
//<Element, Data>: View where Element: Identifiable & CustomStringConvertible, Data:RandomAccessCollection, Data.Element : Hashable
struct AdvancedPicker<SelectionElement, AllData> : View
where AllData:RandomAccessCollection,
        AllData.Element:AdvancedPickerRepresentable,
        AllData.Element : Hashable,
       SelectionElement:Equatable, //being able to call the contains
      AllData.Element == SelectionElement{
    //Hashable: For ForEach

//Notes:
// SelectionElement needs to conform to equatable so it can call the "contains" and "remove" method.
    
    @Binding var selectionSet: [SelectionElement]// selection of items //Should elements conform to Identifiable and DATA to Randome Access Collection? //Only WORKS WITH STRINGS FOR NOW
    var posibilitiesList:AllData //= (1..<100).map{"\($0)"} as! Data
    @State private var showSelectionList:Bool = false //determines if it will show the popover view with the items
    
    var selectedOnTop:Bool = false
    
    //Properties
    var labelTitle:String = ""
    var prompt:String = ""
    
    var body: some View {
        LabeledContent(content: {
            Button(action: {showSelectionList = true}, label: { mainLabel })
            
        }, label: {
            Text(labelTitle) // TODO: make this config by the user not as a string but as a View //selectionSet.count == 0 ? Text(prompt) :
        })
        .popover(isPresented: $showSelectionList, attachmentAnchor: .rect(.bounds), arrowEdge: .top){
            List{
                ForEach(posibilitiesList, id:\.self ){ item in
                    Button(action: {toggleSelection(item)}, label: {
                        HStack{
                            selectionSet.contains(item) ? Image(systemName: "checkmark.circle.fill") : Image(systemName: "circle")
                            Text("\(item.listView)") //TODO: Make this definable from th outside or parent View
                            Spacer()
                        }
                    })
                    .buttonStyle(.borderless)
                }
            }
        }
    }
    
    /// Labeld displayed with the data before the user clicks on the Picker
    var mainLabel:some View{
        HStack{
            Spacer()
            selectionSet.isEmpty ? Text(prompt) : Text("\(selectionSet.count.formatted(.number)) selected items")
            Image(systemName: "chevron.right")
        }
    }
    //Conflicting arguments to generic parameter 'Self' ('SelectionElement' (generic parameter of generic struct 'AdvancedPicker') vs. 'AllData.Element' (associated type of protocol 'Sequence'))
    // If the item is in the selection then it removes it, otherwise it will add it
    func toggleSelection(_ item: AllData.Element){
        if selectionSet.contains(item) {
            selectionSet.removeAll(where: {$0 == item})
        }else{
            selectionSet.append(item) //O(1)
        }
    }
}

//struct AdvancedPicker_Previews: PreviewProvider {
//    static var previews: some View {
//        let selection = .constant((1..<10).map{"\($0)"})
//        let allV = .constant((1..<100).map{"\($0)"})
//
//        return AdvancedPicker<[String], Item>(
//    }
//}

