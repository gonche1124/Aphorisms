//
//  SearchResultsContainer.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/13/23.
//

import SwiftUI

struct SearchResultsContainer<T:NSManagedObject, Content:View>:View{
        
    private var fetchRequest:FetchRequest<T>
    private var items: FetchedResults<T>{
        fetchRequest.wrappedValue
    }
    
    @ViewBuilder var elementView: (T)->Content
    
    var body: some View{
        ZStack{
            ScrollView(.horizontal){
                LazyHStack {
                    ForEach(items, id:\.self){ item in
                        elementView(item)
                    }
                }
            }
            
            if items.count == 0 {
                ContentUnavailableView.search(text: "fre")
            }
            
        }
       
        //.frame(height: 110)
      

    }
}

extension SearchResultsContainer{
    
    init(searchingAuthor:String,  _ element: @escaping (T) -> Content) where T == Author{
        
        let predicate = NSPredicate(format: "name CONTAINS[cd] %@", searchingAuthor)
        fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:predicate)
        self.elementView = element
    }
    
    init(searchingThemes:String,  _ element: @escaping (T) -> Content) where T == Theme{
        
        let predicate = NSPredicate(format: "name CONTAINS[cd] %@", searchingThemes)
        fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:predicate)
        self.elementView = element
    }
    
    init(searchingTag:String,  _ element: @escaping (T) -> Content) where T == Tag{
        
        let predicate = NSPredicate(format: "name CONTAINS[cd] %@", searchingTag)
        fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.name)], predicate:predicate)
        self.elementView = element
    }
    
    init(searchingQuote:String, _ element: @escaping (T) -> Content) where T == Quote{
        let predicate = NSPredicate(format: "quoteText CONTAINS[cd] %@", searchingQuote)
        fetchRequest = FetchRequest(sortDescriptors: [SortDescriptor(\.quoteText)], predicate:predicate)
        self.elementView = element
    }
    
}

