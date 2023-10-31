//
//  TextModifiers.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/30/23.
//

import Foundation
import SwiftUI

struct SelectionSubtitleModifier:ViewModifier{
    
    func body(content: Content) -> some View {
        content
            .font(.footnote)
            .foregroundStyle(Color.secondary)
    }
    
}

extension View {
  func selectionSubtitle() -> some View {
    modifier(SelectionSubtitleModifier())
  }
}
