//
//  QuoteList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct QuoteList: View {
    var body: some View {
        List{
            ForEach(1..<100){ item in
                Text("Hello world \(item)")
            }
        }
    }
}

struct QuoteList_Previews: PreviewProvider {
    static var previews: some View {
        QuoteList()
    }
}
