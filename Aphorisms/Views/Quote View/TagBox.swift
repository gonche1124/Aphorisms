//
//  TagBox.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/30/23.
//

import SwiftUI
import CoreData

//TODO: size that fits on vertical/compact layout get a maximum of x ros and then get scroll view

//horizontal view show horizontal scroll view
// Add Prefix when displaying of hashtag

struct TagBox: View {
    
    
    @ObservedObject var quote:Quote
    
    var body: some View {
        if !quote.tagArray.isEmpty {
            GroupBox(content: {
                HStack{
                    ForEach(quote.sortedArray){ tag in
                        Text("\(tag.unwrappedName)")
                            .padding(.horizontal)
                            .background(Color.secondary, in: .capsule)
                            //.background(Capsule().fill(.blue))
                    }
                    Spacer()
                }
            }, label: {
                Text("Total Tags: \(quote.tagArray.count)")
                    .foregroundStyle(Color.secondary)
            })
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    let quote = PersistenceController.previewQuotes[4]
    return VStack{
                TagBox(quote: quote)
                    .padding()
            }
            .frame(width: 350, height: 300)
}
