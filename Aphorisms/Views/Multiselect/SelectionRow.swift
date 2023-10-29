//
//  SelectionRow.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/24/23.
//

import SwiftUI
import CoreData



/// Shows a label with a selection circle
struct SelectionRow:View{
    
    let title:String
    var selectionState:Bool
    let onToggle: () -> Void
    
    var body: some View {
        Button(action: {onToggle()}
               , label: {
            Label(
                title: { Text(title) },
                icon: { Image(systemName: selectionState ? "checkmark.circle.fill" : "circle") }
            )
        })
        .buttonStyle(.borderless)
    }
}

extension SelectionRow{
    
    /// Creates a Selectable row with a circle
    /// - Parameters:
    ///   - item: String to show in the label
    ///   - state: boolean representing if the row is selected or not
    ///   - onToggle: Action to execute when user chsanges state of row
    init(_ item: String, state:Bool, onToggle: @escaping () -> Void) {
        self.selectionState = state
        self.onToggle = onToggle
        self.title = item
    }
}
    
#Preview {
    Group{
        SelectionRow("Adventure", state: true, onToggle: {})
        SelectionRow("Adventure", state: false, onToggle: {})
    }
   
}
