//
//  SampleData.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/22/24.
//

import SwiftUI
import SwiftData


struct SampleData: PreviewModifier {
    
    static func makeSharedContext() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Quote.self, configurations: config)
        //Quote.makeSampleTrips(in: container)
        return container
    }
    
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}

//extension PreviewTrait where T == Preview.ViewTraits {
//    @MainActor static var sampleData: Self = .modifier(SampleData())
//}


//#Preview(traits: .sampleData) {
//    @Previewable @Query var trips: [Trip]
//    TripDetail(trip: trips.first)
//}
