//
//  QuoteActionToolbar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/2/23.
//

import SwiftUI
import CoreTransferable

//toolbarrole(.editor)
struct QuoteActionToolbar: ToolbarContent {
    
    @EnvironmentObject var updatter: AppModel
    
    @ObservedObject var quote: Quote
     
    var body: some ToolbarContent {
        ToolbarItemGroup{
            #if os(macOS)
            Button(action: onEdit, label: {
                Label.editLabel
                    .foregroundColor(.accentColor)
            })
                
            ShareLink(item: quote, message: Text("message"),
                      preview: SharePreview(quote.unwrappedQuoteText) )
                
            
            Button(role: .destructive, action: deleteAction, label: { Label.deleteLabel
                    .foregroundColor(.red)}
            )
            
            #elseif os(iOS)
            Menu(content: {
                Button(action: onEdit, label: { Label.editLabel })
                ShareLink(item: quote, message: Text("message"),
                          preview: SharePreview(quote.unwrappedQuoteText) )
                Divider()
                Button(role: .destructive, action: deleteAction, label: { Label.deleteLabel})
            }, label: {
                Label.moreActions
            })
            .menuStyle(.borderlessButton)
            #endif
        }
    }
    
    //MARK: - Actions
    func onEdit(){
        updatter.updateEntity = .quote(quote)
    }
    
    func deleteAction(){
        updatter.deleteEntity = .quote(quote)
    }

}

#warning("Fix preview")
//#Preview {
//    
//    let qq = PersistenceController.previewQuotes[0]
//    
//    return NavigationStack{
//        Text("aa")
//            .padding()
//    }
//    .frame(width:450, height: 200)
//    .toolbar{
//        QuoteActionToolbar(quote:qq)
//    }
//}
