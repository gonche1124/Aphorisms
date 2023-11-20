//
//  CardResult.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/13/23.
//

import SwiftUI

struct CardResult:View {
    
    let title:String
    var subtitle: String?
    var totalquotes:Int?
    
    /// Dimensions
    var height:CGFloat
    var width:CGFloat
    
    var body: some View {
        ZStack(alignment: .bottomLeading){

            Rectangle()
                .fill(.clear)
                //.frame(width: width, height: height)
                
           
            Text(title)
                .font(.subheadline)
                .foregroundColor(.primary)
                .lineLimit(...2)
                .padding([.leading, .bottom], 3)
            
            VStack {
                HStack {
                    Spacer()
                    Text("\(totalquotes ?? 0)")
                        .foregroundStyle(.white)
                        .padding([.top, .trailing], 3)
                }
                Spacer()
            }
        
        }
        .padding(4)
        .background(.purple, in: RoundedRectangle(cornerRadius: 8))
        .frame(width: width, height: height)
        
    }
    
    /// Initializer
    init(title: String, subtitle: String? = nil, total: Int? = nil, height:CGFloat = 60, width:CGFloat = 110) {
        self.title = title
        self.subtitle = subtitle
        self.totalquotes = total
        self.width = width
        self.height = height
    }
}

#Preview {
    NavigationStack{
        CardResult(title: "test an before ")
        CardResult(title: "test an before 2 ")
        CardResult(title: "test an before 3 extremely long very test longer than anything")
        Spacer()
    }
   
        .padding()
        .frame(width: 300, height: 300)
}
