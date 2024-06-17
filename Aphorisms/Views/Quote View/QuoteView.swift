//
//  QuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/6/23.
//

import SwiftUI


extension View {
    /// Applies the given transform if the given condition evaluates to `true`.
    /// - Parameters:
    ///   - condition: The condition to evaluate.
    ///   - transform: The transform to apply to the source `View`.
    /// - Returns: Either the original `View` or the modified `View` if the condition is `true`.
    @ViewBuilder func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}


struct QuoteView: View {
    
    //Environment Variables
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) var colorScheme
    @EnvironmentObject var updatter: AppModel
    
    @ObservedObject var quote:Quote
 
    
    var body: some View {
        VStack(spacing:10){
            topView
            Spacer()
            QuoteAuthorLabel(quote: quote)
            Spacer()
            TagBox(quote: quote)
        }
        .padding()
        .if(colorScheme == .light){ view in
            view.background(Color.white)
        }
        .toolbar{
            ToolbarItemGroup{
                #if os(macOS)
                QuoteActions(quote: quote)
                #elseif os(iOS)
                Menu(content: {
                    QuoteActions(quote: quote)
                }, label: {
                    Label.moreActions
                })
                .menuStyle(.borderlessButton)
                #endif
            }
        }
    }
    
    /// View that includes the heart and the Theme name
    var topView: some View{
        HStack{
            Button(action: toggleFavorite, label: {
                Image(systemName: (quote.favorite ? "heart.fill" : "heart"))
                    .imageScale(.large)
                    .if(quote.favorite){
                        $0.foregroundStyle(Color.red)
                    }
            })
            .buttonStyle(.borderless)
            
                
            Spacer()
            Text(quote.sortedThemes.map{$0.unwrappedName}.formatted(.listWrapped2(3)))
                .textCase(.uppercase)
                .bold()
                .foregroundColor(Color.StarFish.color1)
//                .padding(.horizontal)
//                .padding([.top, .bottom], 3)
//                .background(Color.StarFish.color1, in: RoundedRectangle(cornerRadius: 3))
        }
    }
}

//MARK: - Actions
extension QuoteView{
    
    //toggles fav.
    func toggleFavorite(){
        self.quote.favorite.toggle()
        try? viewContext.save()
    }
}


//MARK: - Preview
#warning("Fix preview")
//#Preview {
//    
//    let quote = PersistenceController.previewQuotes[0]
//    let moc = PersistenceController.preview.container.viewContext
//    
//    return QuoteView(quote: quote)
//            .frame(maxWidth:450)
//            .environment(\.managedObjectContext, moc)
//}


