//
//  RelationshipRow.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/11/23.
//

import SwiftUI
import CoreData

struct RelationshipRow<T: NSManagedObject & Related & Unwrappable>: View {
        
    @ObservedObject var coreEntity:T
    
    var body: some View {
                LabeledContent{
                    Text(coreEntity.total.formatted(.number))
                } label:{
                    Text(coreEntity.unwrappedPrincipal)
                    Text(coreEntity.opposite.formatted(.listWrapped2(5)))
                }
    }
}

#Preview {
    
    let au = PersistenceController.previewQuotes[0].author!
    
    return RelationshipRow(coreEntity: au)
}

