//
//  SearchResultsContainer.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/13/23.
//

import SwiftUI
import CoreData



struct ScopeResults<T:NSManagedObject, Content:View>:View{
    
    private var fetchRequest:FetchRequest<T>
    private var items: FetchedResults<T>{
        fetchRequest.wrappedValue
    }
    
    @ViewBuilder var elementView: (T)->Content
    
    let layout = [GridItem(.adaptive(minimum: 100, maximum: 120))]
    
    var body: some View{
        ZStack{
            ScrollView{
                LazyVGrid(columns: layout){
                    ForEach(items, id:\.self){ item in
                        elementView(item)
                    }
                }
            }
            if items.count == 0 {
                ContentUnavailableView.search
            }
        }
    }
}

extension ScopeResults {
    
    
    init(forAuthor:String,  _ element: @escaping (T) -> Content) where T == Author{
        let predicate = NSPredicate(format: "name CONTAINS[cd] %@", forAuthor)
        fetchRequest = FetchRequest(entity: T.entity(), sortDescriptors: [], predicate: predicate)
        self.elementView = element
    }
    
    init(forTheme:String,  _ element: @escaping (T) -> Content) where T == Theme{
        let predicate = NSPredicate(format: "name CONTAINS[cd] %@", forTheme)
        fetchRequest = FetchRequest(entity: T.entity(), sortDescriptors: [], predicate: predicate)
        self.elementView = element
    }
    
    init(forTag:String,  _ element: @escaping (T) -> Content) where T == Tag{
        let predicate = NSPredicate(format: "name CONTAINS[cd] %@", forTag)
        fetchRequest = FetchRequest(entity: T.entity(), sortDescriptors: [], predicate: predicate)
        self.elementView = element
    }
    
    init(forQuote:String,  _ element: @escaping (T) -> Content) where T == Quote{
        let predicate = NSPredicate(format: "quoteText CONTAINS[cd] %@", forQuote)
        fetchRequest = FetchRequest(entity: T.entity(), sortDescriptors: [], predicate: predicate)
        self.elementView = element
    }
}




