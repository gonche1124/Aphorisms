//
//  SelectionListView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/10/23.
//

import SwiftUI

struct SelectionListView: View {
    
    @State private var selection: String? //Optional since initial state is not selected
    var title:String
    
    //Controls
    @State private var searchString:String = ""

    let names = (1..<100).map{"Num \($0)"}
    
    var body: some View {
        List(searchResults, id: \.self, selection: $selection) { name in
            Text(name)
        }
        .searchable(text: $searchString, placement: .sidebar, prompt: Text("Enter search term"))
        .navigationTitle(title)
        
    }
    
    /// Live filtered array/Collection
    var searchResults: [String] {
          if searchString.isEmpty {
              return names
          } else {
              return names.filter { $0.contains(searchString) }
          }
      }
}

//MARK: - Custom Init
extension SelectionListView{
    
    /// Base initializer
    init(_ title:String = ""){
        self.title = title
    }
}

//MARK: - Preview
struct SelectionListView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack{
            SelectionListView()
        }
        
        
    }
}
