//
//  QuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/6/23.
//

import SwiftUI

struct QuoteView: View {
    
    var quote:Quote
    
    @State private var isEditing:Bool = false //present Modal
    
    var body: some View {
        VStack{
            HStack{
                Image(systemName: "heart.fill")
                Spacer()
                Text(quote.themeName)
                    .font(.callout)
                    .foregroundColor(.red)
            }
            
            Text(quote.quoteText)
                .multilineTextAlignment(.center)
                .italic()
            Text(quote.authorName)
                .foregroundColor(.secondary)
            
            
            GroupBox(content: {
                HStack{
                    ForEach(quote.tags){ tag in
                        Text("\(tag.name)")
                    }
                    Spacer()
                }
            }, label: {
                Text("Total Tags: \(quote.tags.count)")
            })
            .frame(maxWidth: .infinity, alignment: .leading)
            
            
            
        
            
        }
        .padding()
        .toolbar{
            Menu(content: {
                Button(action: {isEditing.toggle()}, label: {
                    Label("Edit Details", systemImage: "pencil")
                })
                Button(action: {}, label: {
                    Label("Love Quote", systemImage: "heart")
                })
                Button(action: {}, label: {
                    Label("Share Quote", systemImage: "square.and.arrow.up")
                })
                Divider()
                Button(action: {}, label: {
                    Label("Delete Quote", systemImage: "trash")
                })
                
            }, label: {Label("More Actions", systemImage: "ellipsis.circle")})
        }
        .sheet(isPresented: $isEditing){
            EnterQuoteView(.update(quote))
        }
    }
        
}

//MARRK: - Preview
struct QuoteView_Previews: PreviewProvider {
    static var previews: some View {
        
            QuoteView(quote: mockQuotes.first!)
                .frame(maxWidth:450)
        
        
    }
}
