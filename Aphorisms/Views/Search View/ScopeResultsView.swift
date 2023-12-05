//
//  SearchResultsContainer.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/13/23.
//

import SwiftUI
import CoreData



struct ScopeResults<T:NSManagedObject, Content:View>:View{
    
    //Environment
    @EnvironmentObject var appModel: AppModel
    @Environment(\.managedObjectContext) var moc:NSManagedObjectContext
    
    
    //Fetch results
    private var fetchRequest:FetchRequest<T>
    private var items: FetchedResults<T>{
        fetchRequest.wrappedValue
    }
    
    private var searchString: String
    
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
                //Empty results
                ContentUnavailableView(label: {
                    Label("no results for \(searchString)", systemImage: "magnifyingglass")
                }, description: {
                    Text("Check the spelling, try a new search, or create a new \(T.entity().name ?? "") ")
                }, actions: {
                    Button(action: createNewEntity, label: {
                        Label("Create with: \(searchString)", systemImage: "plus")
                    })
                })
            }
        }
    }
    
    func createNewEntity(){
        let newEntity = T.init(context: moc)
        newEntity.setValue(searchString, forKey: "name")
        if let author = newEntity as? Author{
            appModel.updateEntity = .author(author)
        }else if let topic = newEntity as? Theme {
            appModel.updateEntity = .topic(topic)
        }else if let tag = newEntity as? Tag {
            appModel.updateEntity = .tag(tag)
        }
        
    }
}

extension ScopeResults {

    init(_ search:String, min:CGFloat = 120, max:CGFloat = 120, _ element: @escaping (T) -> Content ){
        let predicate = NSPredicate(format: "%K CONTAINS[cd] %@", T.entity().searchKey, search)
        fetchRequest = FetchRequest(entity: T.entity(), sortDescriptors: [], predicate: predicate)
        self.elementView = element
        self.layout = [GridItem(.adaptive(minimum: min, maximum: max))]
        self.searchString = search
    }
}




