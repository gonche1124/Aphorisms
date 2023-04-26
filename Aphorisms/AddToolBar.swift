//
//  AddToolBar.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/25/23.
//

import SwiftUI

struct AddToolBar: View {
    
    @State private var showingPopover = false
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .popover(isPresented: $showingPopover){
                SingleQuoteView()
            }
    }
}

struct AddToolBar_Previews: PreviewProvider {
    static var previews: some View {
        AddToolBar()
    }
}
