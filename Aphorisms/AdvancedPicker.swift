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

extension TagStruct:AdvancedPickerRepresentable{
    var listView: String {
        self.name
    }
}

//TODO: Move into framework
//TODO: isEmpty for Selection should exclude ""
struct AdvancedPicker<SelectionElement, AllData> : View
where AllData:RandomAccessCollection,
      AllData.Element : AdvancedPickerRepresentable,
        AllData.Element : Hashable//,
      ,AllData.Element == SelectionElement
{
    //Hashable: For ForEach

//Notes:
// SelectionElement needs to conform to equatable so it can call the "contains" and "remove" method.
    
    @Binding var selectionSet: [SelectionElement]
    var posibilitiesList:AllData
    @State private var showSelectionList:Bool = false //determines if it will show the popover view with the items
    
    var selectedOnTop:Bool = false
    
    //Properties
    var labelTitle:String = ""
    var prompt:String = ""
    var emptyElement:AllData.Element?
    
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
    
    /// Labeld displayed with the data before the user clicks on the Picker.
    var mainLabel:some View{
        Group{
            if isNullOrEmpty {
                HStack{
                    Text(prompt)
                    Spacer()
                    Image(systemName: "chevron.right")
                }
            }else{
                HStack{
                    Spacer()
                    Text("\(selectionSet.count.formatted(.number)) items selected")
                    Image(systemName: "chevron.right")
                }
            }
        }
        
       
    }

    // If the item is in the selection then it removes it, otherwise it will add it
    func toggleSelection(_ item: AllData.Element){
        if selectionSet.contains(item) {
            selectionSet.removeAll(where: {$0 == item})
        }else{
            selectionSet.append(item) //O(1)
        }
    }
    
    /// Returns TRUE or FALSE wether or not the selection contains an empty element, defined by the initializer.
    private var isNullOrEmpty:Bool{
        //Checks to see if an empty element was defined
        guard let emptyElement = emptyElement else {
            return selectionSet.isEmpty
        }
        
        //Check the szie to see if it is worth checking the contains
        guard selectionSet.count == 1 else {
            return false
        }
        
        //Check if the element is null
        return emptyElement == selectionSet.first!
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

