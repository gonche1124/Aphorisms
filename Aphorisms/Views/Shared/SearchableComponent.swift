//
//  SearchableComponent.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/28/23.
//

import SwiftUI

struct SearchableComponent: View {
    
    @Binding var searchtxt: String
    @FocusState private var isSearchFocused: Bool // Track focus state
        
        var body: some View {
            HStack {
                HStack {
                    Image(systemName: "magnifyingglass")
                    TextField("Search", text: $searchtxt)
                        .focused($isSearchFocused) // Track focus state
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                }
                .padding(.horizontal)
                .background(Color.clear)
                
                //.background(Color(.secondarySystemBackground))
                .cornerRadius(10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
                
                if isSearchFocused {
                    Button("Cancel") {
                        searchtxt = ""
                        withAnimation(.spring()) {
                            isSearchFocused = false
                        }
                    }
                    .transition(.move(edge: .trailing)) // Add animation for cancel button
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal)
        }
}

#Preview {
    SearchableComponent(searchtxt: .constant("tre"))
}
