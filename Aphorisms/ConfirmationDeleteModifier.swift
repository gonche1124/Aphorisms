//
//  ConfirmationDeleteModifier.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/5/23.
//

import Foundation
import SwiftUI
import CoreData



struct ConfirmationDeleteEntity:ViewModifier{
    
    @Environment(\.managedObjectContext) var managedObjectContext
    
    @Binding var isPresenting:Bool
    @Binding var entityToDelete:NSManagedObject?
    var messageString:String = "Are you sure you want to delete it?"
    
    //Optional actoin for the end.
    let onDismissHandler: (() -> Void)?
    
    
    func body(content:Content) -> some View{
        content
            .confirmationDialog("DeleteRR"
                                , isPresented: $isPresenting
                                , presenting: entityToDelete
                                , actions: { inputData in
                // Delete
                Button(role: .destructive, action: deleteEntity, label: {Label.deleteLabel})
                
            }
            , message: { inputData in
                Text("\(messageString)")
            })
        
    }
    
    /// Deletes the entity in question.
    func deleteEntity(){
        //Called when exits
        defer {
            //Called Method passed from the top
            onDismissHandler?()
            
        }
        guard let entity = entityToDelete else {
            return
        }
        managedObjectContext.delete(entity)
        
    }
}

//MARK: - Extebnsion for view
extension View{
    
    func confirmDeleteAction(isPresenting:Binding<Bool>, data:Binding<NSManagedObject?>, onDismiss: (() -> Void)? = nil)->some View{
        modifier(ConfirmationDeleteEntity(isPresenting: isPresenting, entityToDelete: data, onDismissHandler: onDismiss))
    }
}
