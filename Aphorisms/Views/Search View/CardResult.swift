//
//  CardResult.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/13/23.
//

import SwiftUI

struct CardResult:View {
    
    //Main Attributes.
    var title:String?
    var subtitle: String?
    var totalquotes:Int?
    
    //Scope Sty;e
    let style:AphorismosScopes
    
    var body: some View {
        ZStack(alignment: alignment){

            Rectangle()
                .fill(.clear)
            
            Text(title ?? "")
                .fontWeight(.thin)
                .lineLimit(...4)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .padding(2)
                .opacity(titleVisible)
            
           
            Text(subtitle ?? "")
                .textCase(style.textCase)
                .fontWeight(style.fontWeight)
                .font(style.font)
                .lineLimit(...2)
                .foregroundColor(.primary)
                .padding([.leading, .bottom], 3)
                .opacity(subtitleVisible)
            
            VStack {
                HStack {
                    Spacer()
                    Text("\(totalquotes ?? 0)")
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding([.top, .trailing], 3)
                        .opacity(totalVisible)
                }
                Spacer()
            }
        }
        .padding(4)
        .background(Color.StarFish.color2, in: RoundedRectangle(cornerRadius: 8))
        //.frame(width: width, height: height)
        
    }
    
    //Visibility
    var titleVisible:Double{
        title == nil ? 0 : 1
    }
    
    var totalVisible:Double{
        ((totalquotes ?? 0) == 0) ? 0 : 1
    }
    
    var subtitleVisible:Double{
        subtitle == nil ? 0 : 1
    }
    
    //Alignemnt
    var alignment:Alignment{
        subtitle == nil ? .center : .bottomLeading
    }
    
    /// Initializer
    init(title: String? = nil, subtitle: String? = nil, total: Int? = nil, titleFont:Font = .title3, titleCase:Text.Case = Text.Case.uppercase, weight:Font.Weight = .light) {
        self.title = title
        self.subtitle = subtitle
        self.totalquotes = total
        self.style = .Quotes
    }
}


extension CardResult{
    
    //init when Theme
    init(from:Theme){
        self.subtitle = from.unwrappedName
        self.totalquotes = from.total
        self.style = .Themes
    }
    
    init(from:Author){
        self.subtitle = from.unwrappedName
        self.totalquotes = from.total
        self.style = .Authors
    }
    
    init(from:Tag){
        self.subtitle = from.unwrappedName
        self.totalquotes = from.total
        self.style = .Tags
    }
    
    init(from:Quote) {
        self.title = from.unwrappedQuoteText
        self.style = .Quotes
    }
    
}


#Preview {
    NavigationStack{
        Group{
            CardResult(subtitle: "test an before ", total: 34)
            CardResult(subtitle: "test an before 2  loremp psum lorem psums kshdf  saj jasdhfsj sedium baritus  sdfh sjsdbfh sjdbfh adjk h g jdfj tututuy tutrtrtrt", total: 3234)
            CardResult(subtitle: "test an before 3 extremely long very test longer than anything")
        }
        .frame(height: 70)
   
        Spacer()
    }
   
        .padding()
        .frame(width: 300, height: 300)
}
