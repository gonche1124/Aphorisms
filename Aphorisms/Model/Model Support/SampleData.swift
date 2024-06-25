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
        Quote.makeSampleQuotes(in: container, assetName:"AZQuotes100Preview")
        Quote.makeSampleQuotes(in: container, assetName: "WSQuotes100Preview")
        try container.mainContext.save()
        return container
    }
    
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    @MainActor static var sampleData: Self = .modifier(SampleData())
}


extension Quote {
    
    @MainActor static func makeSampleQuotes(in container:ModelContainer, assetName:String){
        
        guard let asset = NSDataAsset(name: assetName) else {
            fatalError("Missing data asset: \(assetName)")
        }
        
        //Setups the decoder
        guard let loadedQuotes = try? JSONDecoder().decode([Quote].self, from: asset.data) else {
            fatalError("Failed to decode \(assetName) from bundle.")
        }
        
        //Array
        loadedQuotes.forEach{container.mainContext.insert($0)}
        
//        do {
//            try container.mainContext.save()
//        }catch {
//            print("Could not save: \(error.localizedDescription)")
//        }
    }
}
