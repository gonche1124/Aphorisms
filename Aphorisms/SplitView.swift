//
//  ContentView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/5/23.
//

import SwiftUI

struct SplitView: View {
    var body: some View {
        
        NavigationSplitView(sidebar: {
            SidebarView()
        }, detail: {
            StackView()
        })
    }
}

struct SplitView_Previews: PreviewProvider {
    static var previews: some View {
        SplitView()
    }
}
