//
//  StatusProgressView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/4/23.
//

import SwiftUI

struct StatusProgressView: View {
    
    @Binding var status:StatusInfo

    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        ProgressView()
        ProgressView(label: {Text("label")})
        
        ProgressView(value: status.current ?? 0,
                     total: status.total ?? 1,
                     label: {
            Text(status.title)
        }, currentValueLabel: {
            Text(status.subtitle)
        })
    }
}

#Preview {
    @State var st1 = StatusInfo(title: "Test1", subtitle: "Progressing Tes2", current: 2, total: 5)
    
    NavigationStack{
        StatusProgressView(status: $st1)
    }
    .frame(width: 350, height: 250)
    .toolbar{
        ProgressView(label: {Text("label")})

    }
    
}
