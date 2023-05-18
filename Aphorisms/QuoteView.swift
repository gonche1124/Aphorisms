//
//  QuoteView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/6/23.
//

import SwiftUI

struct QuoteView: View {
    
    //Environment Variables
    @Environment(\.managedObjectContext) private var viewContext
    
    var quote:Quote
    
    @State private var isEditing:Bool = false //present Modal
    
    var body: some View {
        VStack(spacing:10){
            topView
            Spacer()
            Text(quote.unwrappedQuoteText)
                .font(.title2)
                .multilineTextAlignment(.center)
                .italic()
                .padding(.horizontal)
            Text(quote.unwrappedAuthorName)
                .foregroundColor(.secondary)
                .font(.title3)
                .frame(maxWidth:.infinity,alignment: Alignment.init(horizontal: .leadingTwoThirds, vertical: .center))
            
            Spacer()
            GroupBox(content: {
                HStack{
                    ForEach(quote.tagArray){ tag in
                        Text("\(tag.unwrappedName)")
                            .padding(.horizontal)
                            .background(Capsule().fill(.blue))
                    }
                    Spacer()
                }
            }, label: {
                Text("Total Tags: \(quote.tagArray.count)")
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
    var topView: some View{
        HStack{
            Image(systemName: "heart.fill")
                .imageScale(.large)
            Spacer()
            Text(quote.unwrappedTopicName)
                .textCase(.uppercase)
                .bold()
                .foregroundColor(.accentColor)
        }
    }
        
}

//TODO: move to Framework
private struct SecondThirdAlignment: AlignmentID {
    static func defaultValue(in context: ViewDimensions) -> CGFloat {
        (context.height / 3)*2
    }
}

private struct LeadingTwoThirdsAlignment:AlignmentID{
    static func defaultValue(in context: ViewDimensions) -> CGFloat {
        (context.width / 3) * 2
    }
}

extension HorizontalAlignment{
    static let leadingTwoThirds = HorizontalAlignment(LeadingTwoThirdsAlignment.self)
}

extension VerticalAlignment {
    static let secondThird = VerticalAlignment(SecondThirdAlignment.self)
}




//MARRK: - Preview
struct QuoteView_Previews: PreviewProvider {
    
    
    
    static var previews: some View {
        let sampleQuote = Quote(fromStruct: mockQuotes.first!, in: previewContext)
            return QuoteView(quote: sampleQuote)
                .frame(maxWidth:450)
                .environment(\.managedObjectContext, previewContext)
        
        
    }
}
