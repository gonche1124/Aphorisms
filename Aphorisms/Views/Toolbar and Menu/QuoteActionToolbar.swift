//
//  QuoteActionToolbar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/2/23.
//

import SwiftUI
import CoreTransferable

//toolbarrole(.editor)
struct QuoteActionToolbar<T: Transferable>: ToolbarContent {
    
    // Actions
    let editingAction: ()->Void
    let favoriteAction: ()->Void
    let deleteAction: ()->Void
    let shareItem: T
     
    var body: some ToolbarContent {
        ToolbarItemGroup{
            #if os(macOS)
            Button(action: { editingAction() }, label: { Label.editLabel })
            ShareLink(item: shareItem, preview: SharePreview("test"))
            Button(role: .destructive, action: { deleteAction() }, label: { Label.deleteLabel})
            #elseif os(iOS)
            Menu(content: {
                Button(action: { editingAction() }, label: { Label.editLabel })
                Button(action: { favoriteAction() }, label: { Label.loveLabel })
                ShareLink(item: shareItem, preview: SharePreview("test"))
                Divider()
                Button(role: .destructive, action: { deleteAction() }, label: { Label.deleteLabel})
            }, label: {
                Label.moreActions
            })
            .menuStyle(.borderlessButton)
            #endif
        }
    }
    
    @ViewBuilder
    var baseSetAction:some View{
            Button(action: { editingAction() }, label: { Label.editLabel })
            //Button(action: { favoriteAction() }, label: { Label.loveLabel })
            ShareLink(item: shareItem, preview: SharePreview("test"))
    }
}


extension QuoteActionToolbar {
    init(editing: @escaping ()->Void = {}, favorite: @escaping ()->Void={}, sharing:T,
        deleting: @escaping ()->Void = {}){
        editingAction = editing
        favoriteAction = favorite
        deleteAction = deleting
        shareItem = sharing
    }
}

#Preview {
    NavigationStack{
        Text("aa")
            .padding()
    }
    .frame(width:450, height: 200)
    .toolbar{
        QuoteActionToolbar(sharing: URL(string:"test")!)
    }
    .toolbarRole(.editor)
}
