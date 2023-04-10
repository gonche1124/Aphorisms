//
//  TopicList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct TopicList: View {
    var body: some View {
        List{
            ForEach(1..<100){ num in
                NavigationLink(value: num){
                    Text("Theme number \(num)")
                }
            }
        }
        .navigationDestination(for: Int.self){ sele in
            QuoteList()
        }
        
    }
}

struct TopicList_Previews: PreviewProvider {
    static var previews: some View {
        TopicList()
    }
}
