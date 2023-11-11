//
//  SelectableList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/29/23.
//

import Foundation
import CoreData
import SwiftUI

struct SelectableList<T:NSManagedObject & Unwrappable, Content:View>:View {
    
    private var fetchRequest:FetchRequest<T>
    private var items: FetchedResults<T>{
        fetchRequest.wrappedValue
    }
    @Binding var selectedItems:Set<T>
    
    @Environment(\.isSearching) private var isSearching
    
    var header:Content
    
    let isSingleSelection:Bool
    
    var body: some View {
        
        #if os(iOS)
        if !isSearching { header }
        #endif
        
        List{
            #if os(macOS)
            header
            #endif
            ForEach(items, id:\.self) { item in
                SelectionRow(item.unwrappedPrincipal, state: selectedItems.contains(item)) {
                    isSingleSelection ? singleItemAction(item) : multipleSelectionAction(item)
                }
            }
        }
    }
    
    /// Action executed when single selection is allowed
    func singleItemAction(_ item:T){
        if !selectedItems.contains(item){
            if !selectedItems.isEmpty {
                selectedItems.removeFirst()
            }
            selectedItems.insert(item)
        }
    }
    
    /// Action executed when multiple selection is allowed
    func multipleSelectionAction(_ item:T){
        if selectedItems.contains(item) {
            selectedItems.remove(item)
        }else{
            selectedItems.insert(item)
        }
    }
}

//Mark: - Init
extension SelectableList{
    
    /// Creates a electable list when the entuty is a Theme
    /// - Parameters:
    ///   - predicate: <#predicate description#>
    ///   - selectedIems: <#selectedIems description#>
    init(_ predicate:NSPredicate?, selection:Binding<Set<T>>, @ViewBuilder _ header: () -> Content) where T == Theme{
        fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:predicate)
        self._selectedItems = selection
        self.header = header()
        self.isSingleSelection = false
    }
    
    /// Creates a electable list when the entuty is a Theme
    /// - Parameters:
    ///   - predicate: <#predicate description#>
    ///   - selectedIems: <#selectedIems description#>
    init(_ predicate:NSPredicate?, selection:Binding<Set<T>>, @ViewBuilder _ header: () -> Content) where T == Author{
        fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:predicate)
        self._selectedItems = selection
        self.header = header()
        self.isSingleSelection = true
    }
    
    /// Creates a electable list when the entuty is a Theme
    /// - Parameters:
    ///   - predicate: <#predicate description#>
    ///   - selectedIems: <#selectedIems description#>
    init(_ predicate:NSPredicate?, selection:Binding<Set<T>>, @ViewBuilder _ header: () -> Content) where T == Tag{
        fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:predicate)
        self._selectedItems = selection
        self.header = header()
        self.isSingleSelection = false
    }
}
    
   


