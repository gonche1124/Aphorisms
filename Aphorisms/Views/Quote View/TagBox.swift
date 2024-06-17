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
                ScrollView(.horizontal){
                    HStack{
                        ForEach(quote.sortedTags){ tag in
                            Text("\(tag.unwrappedNameHashtag)")
                                .foregroundStyle(.white)
                                .padding(.horizontal)
                                .background(Color.accentColor, in: RoundedRectangle(cornerRadius: 4))
                            //TODO: Into custom style label???
                        }
                        Spacer()
                    }
                }
               
            }, label: {
                Text("TagBox.TotalTags: \(quote.tagArray.count)", comment: "Title of the tag box with the number of total tags")
                    .foregroundStyle(Color.secondary)
            })
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#warning("Fix preview")
//#Preview {
//    let quote = PersistenceController.previewQuotes[4]
//    return VStack{
//                TagBox(quote: quote)
//                    .padding()
//            }
//            .frame(width: 350, height: 300)
//}
