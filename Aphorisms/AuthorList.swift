//
//  AuthorList.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct AuthorList: View {
    var body: some View {
        List{
            ForEach(1..<100){ num in
                Text("Author number \(num)")
            }
        }
    }
}

struct AuthorList_Previews: PreviewProvider {
    static var previews: some View {
        AuthorList()
    }
}
