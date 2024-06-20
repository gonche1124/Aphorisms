//
//  SelectableList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/29/23.
//

import Foundation
import SwiftUI
import SwiftData

struct SelectableList<T:PersistentModel & Unwrappable, Content:View>:View {
    
    //Environment
    @EnvironmentObject var appModel : AppModel
    @Environment(\.modelContext) private var modelContext
    
    //Results
    @Query() var items:[T]
//    private var fetchRequest:FetchRequest<T>
//    private var items: FetchedResults<T>{
//        fetchRequest.wrappedValue
//    }
    @Binding var selectedItems:Set<T>
    
    @Environment(\.isSearching) private var isSearching
    
    var header:Content
    
    let isSingleSelection:Bool
    private var config: SelectionListConfig
    
    var body: some View {
                
        List{
            header
                .listRowSeparator(.hidden, edges: .all)
                
            ForEach(items, id:\.self) { item in
                SelectionRow(item.unwrappedPrincipal, state: selectedItems.contains(item)) {
                    isSingleSelection ? singleItemAction(item) : multipleSelectionAction(item)
                }
            }
        }
        #if os(macOS)
        .listStyle(.sidebar)
        #elseif os(iOS)
        .listStyle(.plain)
        #endif
        .overlay{
            if items.isEmpty {
                //Empty results
                ContentUnavailableView(label: {
                    Label("no results for \(config.searchText)", systemImage: "magnifyingglass")
                }, description: {
                    Text("Check the spelling, try a new search, or create a new  ") //TODO: Implement
                }, actions: {
                    Button(action: createNewEntity, label: {
                        Label("Create with: \(config.searchText)", systemImage: "plus")
                    })
                })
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
    
    /// If  the results re empty, it will create  a new entity
    func createNewEntity(){
        
        #warning("Implement")
//        let newEntity = T.init(context: moc)
//        newEntity.setValue(config.searchText, forKey: "name")
    }
}

//Mark: - Init
extension SelectableList{
    
    /// Creates a electable list when the entuty is a Theme
    /// - Parameters:
    ///   - predicate: <#predicate description#>
    ///   - selectedIems: <#selectedIems description#>
    init(_ config:SelectionListConfig, selection:Binding<Set<T>>, @ViewBuilder _ header: () -> Content) where T == Theme{
        //fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:config.predicate)
        self._selectedItems = selection
        self.header = header()
        self.isSingleSelection = false
        self.config = config
    }
    
    /// Creates a electable list when the entuty is a Theme
    /// - Parameters:
    ///   - predicate: <#predicate description#>
    ///   - selectedIems: <#selectedIems description#>
    init(_ config:SelectionListConfig, selection:Binding<Set<T>>, @ViewBuilder _ header: () -> Content) where T == Author{
        //fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:config.predicate)
        self._selectedItems = selection
        self.header = header()
        self.isSingleSelection = true
        self.config = config
    }
    
    /// Creates a electable list when the entuty is a Theme
    /// - Parameters:
    ///   - predicate: <#predicate description#>
    ///   - selectedIems: <#selectedIems description#>
    init(_ config:SelectionListConfig, selection:Binding<Set<T>>, @ViewBuilder _ header: () -> Content) where T == Tag{
        //fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:config.predicate)
        self._selectedItems = selection
        self.header = header()
        self.isSingleSelection = false
        self.config = config
    }
    
    //SelectionListConfig
}

#warning("Implement Preview")
//#Preview {
//    NavigationStack{
//        ThemeSelection(selectedItems: .constant(Set()))
//            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
//    }
//}


