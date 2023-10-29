//
//  QuoteList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI
import CoreData

struct QuoteList: View {
    
    /// Environment Variables
    @Environment(\.managedObjectContext) var managedObjectContext
    @Environment(\.editMode) private var editMode
    
    @FetchRequest(sortDescriptors: [SortDescriptor(\.quoteText)], animation: .default)
    var quotes:FetchedResults<Quote>
    
    @State private var searchText = ""
    @State private var showEditQuote : EnterQuoteViewStruct.SingleQuoteViewType? = nil
    @State private var confirmDelete:Bool = false
    @State private var deleteQuote:NSManagedObject? = nil
    
    var title:String = "Quotes" //Default value for title
    private var basePredicate :NSPredicate = NSPredicate(value: true)
    
    var body: some View {
        List{
            ForEach(quotes){ item in
                NavigationLink(value: item){
                    QuoteCell(quote: item)
                        .padding(.horizontal)
                        .padding(.bottom)
                        .frame(maxWidth: .infinity)
                        .contextMenu{
                            Button(action: {showEditQuote = .update(item)}, label: {Label.editLabel})
                            Button(action: {deleteSelectedQuote(quote: item)}, label: {Label.deleteLabel})
                            Button(action: {item.favorite.toggle()}, label: {Label.favoritesLabel})
                        }
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search for Quotes")
        .onChange(of: searchText, perform: updatePredicate)
        .responsiveNavigationTitle(title, subtitle: subtitleString)
        .confirmDeleteAction(isPresenting: $confirmDelete, data: $deleteQuote)
        .sheet(item: $showEditQuote){ item in
            EnterQuoteViewStruct(item)
        }
        
    
    }
    
    /// Shows the current items on screen.
    var subtitleString:String{
        let nsfr = NSFetchRequest<NSFetchRequestResult>(entityName: "Quote")
        nsfr.predicate = basePredicate
        guard let total = try? managedObjectContext.count(for: nsfr) else {
            return "error"
        }
        let totalString = total.formatted(.number)
        if total == quotes.count {
            return "Showing all \(totalString)"
        }else{
            return "Showing \(quotes.count.formatted(.number)) out of \(totalString)"
        }
    }
    
    /// Deletes the current quote.
    func deleteSelectedQuote(quote:Quote){
        confirmDelete  = true
        deleteQuote = quote
    }
    
 
}

//Actions and inits
extension QuoteList{
    
    /// initialier based on a predicate. and a title
    init(predicate:NSPredicate = NSPredicate(value: true), title:String? = nil){
        let sort = SortDescriptor(\Quote.quoteText)
        let fr = FetchRequest(sortDescriptors: [sort], predicate: predicate, animation: .default)
        self.basePredicate = predicate
        self._quotes = fr
        if let title = title {
            self.title = "Quotes for " + title
        }
    }
    
    /// Returns the mixed Predicate or the base depending on the search string
    func updatePredicate(_ searchString:String){
        if searchString.isEmpty {
            quotes.nsPredicate = basePredicate
        }else{
            let newPredicate = NSPredicate(format: "quoteText CONTAINS[cd] %@", searchString)
            quotes.nsPredicate = NSCompoundPredicate(type: .and, subpredicates: [basePredicate, newPredicate])
        }
    }
}


//MARK: - Cell View
struct QuoteCell:View{
    
    @AppStorage("showMetadata") var showMetadata: Bool = true
    
    /// NSManaged Object Entity to be displayed.
    var quote:Quote
    
    var body: some View{
        Grid(alignment: .leading, verticalSpacing: 5){
            if showMetadata{
                GridRow{
                    HStack{
                        Circle()
                            .fill(quote.favorite ? Color.red : Color.clear)
                            .frame(width: 10)
                        Spacer()
                        Text("\(quote.tags?.count ?? 0) tags")
                            .font(.caption2)
                            .padding(.horizontal)
                            .background(.gray)
                            .clipShape(Capsule())
                            .opacity((quote.tags?.count ?? 0 == 0) ? 0 : 1)
                    }
                }
            }
           
            GridRow{
                Text(quote.unwrappedQuoteText)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, showMetadata ? nil : 0)
            
            GridRow{
                Text(quote.unwrappedAuthorName)
                    .multilineTextAlignment(.leading)
                    .foregroundColor(.secondary)
                    .gridCellAnchor(UnitPoint(x: 0.65, y: 0))
            }
            .padding(.horizontal, showMetadata ? nil : 0)
        }
    }
}

struct QuoteCell_Previews:PreviewProvider{
    
    static var previews: some View {
        
        var fr = Quote.fetchRequest()
        var quotes = try? PersistenceController.preview.container.viewContext.fetch(fr)
        
        return List{
            QuoteCell(quote: quotes!.randomElement()! )
            QuoteCell(quote: quotes!.randomElement()!)
            QuoteCell(quote: quotes!.randomElement()!)
        }
    }
}


//MARK: - Preview
//struct QuoteList_Previews: PreviewProvider {
//
//    static var previews: some View {
//        NavigationStack{
//            QuoteList()
//        }
//        .environment(\.managedObjectContext, previewContext)
//
//        NavigationStack{
//            QuoteList()
//        }
//        .previewOn(.iPhone)
//        .environment(\.managedObjectContext, previewContext)
//
//
//    }
//}
