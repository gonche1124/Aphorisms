//
//  CardResult.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/13/23.
//

import SwiftUI

struct CardResult:View {
    
    let title:String
    let subtitle: String?
    let totalquotes:Int?
    
    var body: some View {
        VStack{
            Spacer()
            Text(title)
                .font(.subheadline)
                .fixedSize(horizontal: false, vertical: true)
            Spacer()
        }
        .padding()
        .multilineTextAlignment(.center)
        .frame(width:100, height: 60)
        .background(Color.LakeColors.color6, in: RoundedRectangle(cornerRadius: 8))
    }
    
    init(title: String, subtitle: String? = nil, totalquotes: Int? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.totalquotes = totalquotes
    }
}

#Preview {
    CardResult(title: "test")
        .frame(width: 300, height: 300)
}
