//
//  ThemeSelection.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/25/23.
//

import SwiftUI
import CoreData

struct ThemeSelection: View {
    
    /// All possible values for a Thewme
    @FetchRequest(sortDescriptors: [SortDescriptor(\.name)])
    private var themes:FetchedResults<Theme>
    
    
    /// Binds from the parent view
    @Binding var selectedItems:Set<Theme>
    
    /// Binding for search field.
    @State private var searchText:String = ""
    @State private var config = SelectionListConfig()
    
    var body: some View {
        QuakesView(predicate: config.predicate, selectedIems: $selectedItems)
            .searchable(text: $config.searchText, placement: .sidebar, prompt: "search theme")
//            List{
//                HStack{
//                    VStack(alignment: .leading){
//                        Text("Themes \(themes.count)")
//                        Text("\(selectedItems.count) selected")
//                            .font(.subheadline)
//                    }
//                    Spacer()
//                    Button(action: {}, label: {Label.addNew})
//                        .buttonStyle(.borderless)
//                }
//             
//             
//                ForEach(themes, id:\.self){ topic in
//                    testView(selectedItems: $selectedItems, topic: topic, onToggle: {
//                       
//                        if selectedItems.contains(topic) {
//                            selectedItems.remove(topic)
//                        }else{
//                            selectedItems.insert(topic)
//                        }
//                        // Delay of 7.5 seconds
//                        // after search is cancelled, the correct results are shown
//                       //searchText = ""
//                    })
//                }
//            }
            //.listStyle(.sidebar)
            //.searchable(text: $config.searchText, placement: .sidebar, prompt: "search theme")
//            .onChange(of: searchText){
//                updatePredicate()
//            }
            .navigationTitle("Select Themess")
            
       // }
    }
    
    /// Returns tru or false depending if the theme is in the selectino set
    func isInSelection(_ topic:Theme)->Bool{
        return selectedItems.contains(topic)
    }
    
    /// Toggles the membership of the selected item
    func toggleMembership(_ topic:Theme){
        selectedItems.contains(topic) ? selectedItems.remove(topic) : selectedItems.remove(topic)
    }
    
    /// Updates the fetch request based on the text in the seatch field
    func updatePredicate(){
        themes.nsPredicate = searchText.isEmpty ? nil : NSPredicate(format: "name BEGINSWITH[cd] %@", searchText)
        print("predicate: \(themes.nsPredicate?.description)")
    }
}

// testing
struct SelectionListConfig{
    var searchText = "" {
        didSet {
            predicate = searchText.isEmpty ? nil : NSPredicate(format: "name BEGINSWITH[cd] %@", searchText)
        }
    }
    
    var predicate:NSPredicate?
}

struct QuakesView:View {
    //static var sortDescriptors = [SortDescriptor(\.name)]
    private var fetchRequest:FetchRequest<Theme>
    private var quakes: FetchedResults<Theme>{
        fetchRequest.wrappedValue
    }
    @Binding var selectedItems:Set<Theme>
    
    init(predicate:NSPredicate?, selectedIems:Binding<Set<Theme>>){
        fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:predicate)
        self._selectedItems = selectedIems
    }
    
    var body: some View {
        List(quakes){ quake in
            testView(selectedItems: $selectedItems, topic: quake, onToggle: {
                if selectedItems.contains(quake) {
                    selectedItems.remove(quake)
                }else{
                    selectedItems.insert(quake)
                }
            })
        }
    }
}


//testing 2: Simplify
private struct testView:View {
  
    @Binding var selectedItems:Set<Theme>
    @ObservedObject var topic: Theme
    //@Observ var isSelected: Bool
    var onToggle: () -> Void
    
    var body: some View{
        Button(action: {
            onToggle()
        }, label: {
            Label(
                title: { Text(topic.unwrappedName) },
                icon: { Image(systemName: selectedItems.contains(topic) ? "checkmark.circle.fill" : "circle") }
            )
        })
        .buttonStyle(.borderless)
    }
}

#Preview {
    NavigationStack{
        ThemeSelection(selectedItems: .constant(Set()))
            .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
    }
        
   
   
}

//EXAMPLE
//struct ContentView: View {
//    @FetchRequest(sortDescriptors: [SortDescriptor(\Quake.time, order: .reverse)])
//    private var quakes: FetchedResults<Quake>
//
//    @State private var searchText = ""
//    var query: Binding<String> {
//        Binding {
//            searchText
//        } set: { newValue in
//            searchText = newValue
//            quakes.nsPredicate = newValue.isEmpty
//                           ? nil
//                           : NSPredicate(format: "place CONTAINS %@", newValue)
//        }
//    }
//
//    var body: some View {
//        List(quakes) { quake in
//            QuakeRow(quake: quake)
//        }
//        .searchable(text: query)
//    }
//}
