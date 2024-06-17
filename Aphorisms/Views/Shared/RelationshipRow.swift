//
//  RelationshipRow.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/11/23.
//

import SwiftUI
import CoreData
import SwiftData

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

#warning("Update preview with right code")
//#Preview {
//    
//    let config = ModelConfiguration(isStoredInMemoryOnly: true)
//    let container = try! ModelContainer(for: Author.self, configurations: config)
//    
//    for i in 1..<10 {
//        let author = Author(name: "Example user \(i)")
//        container.mainContext.insert(author)
//    }
//    
//    let au = PersistenceController.previewQuotes[0].author!
//    
//    RelationshipRow(coreEntity: au)
//}

