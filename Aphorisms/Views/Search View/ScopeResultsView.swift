//
//  SearchResultsContainer.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/13/23.
//

import SwiftUI
import SwiftData



struct ScopeResults<T:PersistentModel, Content:View>:View{
    
    //Environment
    @EnvironmentObject var appModel: AppModel
    @Environment(\.modelContext) private var modelContext
    
    
    //Fetch results
//    private var fetchRequest:FetchRequest<T>
//    private var items: FetchedResults<T>{
//        fetchRequest.wrappedValue
//    }
    @Query() var items:[T]
    
    
    private var searchString: String
    private var viewTitle:String
    
    @ViewBuilder var elementView: (T)->Content
    
    let layout:[GridItem] //= [GridItem(.adaptive(minimum: 100, maximum: 120))]
    
    var body: some View{
        ZStack(alignment: .leading){
            
            ScrollView{
                //Title
              resultsTitle
                    .padding([.leading, .top], 5)
                    .opacity(items.count > 0 ? 1 : 0)
                
                LazyVGrid(columns: layout){
                    ForEach(items, id:\.self){ item in
                        elementView(item)
                            .frame(maxWidth: .infinity, minHeight: 70)
                    }
                }
                //.border(.yellow)
            }
            if items.count == 0 {
                //Empty results
                NoContentView<T>(searchString:searchString)
//                ContentUnavailableView(label: {
//                    Label("no results for \(searchString)", systemImage: "magnifyingglass")
//                }, description: {
//                    Text("Check the spelling, try a new search, or create a new \(T.entity().name ?? "") ")
//                }, actions: {
//                    Button(action: createNewEntity, label: {
//                        Label("Create with: \(searchString)", systemImage: "plus")
//                    })
//                    .buttonStyle(.bordered)
//                })
                .frame(maxWidth: .infinity)
            }
        }
    }
    
    //Results Title
    var resultsTitle: some View{
        HStack{
            VStack(alignment:.leading){
                Text(viewTitle)
                    .font(.title)
                Text("\(items.count) items found")
                    .font(.subheadline)
            }
            Spacer()
        }
    }
    
    func createNewEntity(){
        
        appModel.updateEntity = updaterType(create: T.self, withValue: searchString, in: modelContext)
                
    }
}

extension ScopeResults {

    init(_ search:String, min:CGFloat = 120, max:CGFloat = 120, _ element: @escaping (T) -> Content ){
        
        
        
//        let predicate = NSPredicate(format: "%K CONTAINS[cd] %@", T.entity().searchKey, search)
//        fetchRequest = FetchRequest(entity: T.entity(), sortDescriptors: [], predicate: predicate)
        self.elementView = element
        self.layout = [GridItem(.adaptive(minimum: 120, maximum: 200))]
        self.searchString = search
        self.viewTitle = T.schemaMetadata.description
        //T.persistentModelID.entityName//T.entity().name ?? "Nil value"
    }
}



