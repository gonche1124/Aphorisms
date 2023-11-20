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
    
    let layout:[GridItem] //= [GridItem(.adaptive(minimum: 100, maximum: 120))]
    
    var body: some View{
        ZStack(alignment: .leading){
            
            ScrollView{
                HStack{
                    VStack(alignment:.leading){
                        Text("Authors")
                            .font(.title)
                        Text("\(items.count) items found")
                            .font(.subheadline)
                    }
                    Spacer()
                }
                .padding([.leading, .top], 5)
                .opacity(items.count > 0 ? 1 : 0)
                
                
                LazyVGrid(columns: layout){
                    ForEach(items, id:\.self){ item in
                        elementView(item)
                    }
                }
                .border(.yellow)
            }
            if items.count == 0 {
                ContentUnavailableView.search
            }
        }
    }
}

extension ScopeResults {

    init(_ search:String, min:CGFloat = 120, max:CGFloat = 120, _ element: @escaping (T) -> Content ){
        let predicate = NSPredicate(format: "%K CONTAINS[cd] %@", T.entity().searchKey, search)
        fetchRequest = FetchRequest(entity: T.entity(), sortDescriptors: [], predicate: predicate)
        self.elementView = element
        self.layout = [GridItem(.adaptive(minimum: min, maximum: max))]
    }
}




