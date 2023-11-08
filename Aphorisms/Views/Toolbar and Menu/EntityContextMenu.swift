//
//  EntityContextMenu.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/6/23.
//

import SwiftUI

struct EntityContextMenu: View {
    
    @EnvironmentObject var updatter: EntitiesUpdatter
    var actionItem:EntitiesUpdatter.updaterType
    
    var body: some View {
        
        Button(action:  {
            updatter.updateEntity = actionItem
        } , label: { Label.editLabel })
        
        Button(action: {
            updatter.deleteEntity = actionItem
        } , label: { Label.deleteLabel })
    }
}

//#Preview {
//    EntityContextMenu()
//}
