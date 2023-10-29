//
//  LabelStyles.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/27/23.
//

import Foundation
import SwiftUI

struct SelectionLabel:LabelStyle{
    
    func makeBody(configuration: Configuration) -> some View {
        HStack{
            Spacer()
            configuration.title
                .foregroundStyle(Color.secondary)
            configuration.icon
                .imageScale(.medium)
                
                //.foregroundStyle(Color.accentColor)
        }
    }
    
}
