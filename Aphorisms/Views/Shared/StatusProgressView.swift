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
        
        if status.isDetermined {
            ProgressView(value: status.current ?? 0,
                         total: status.total ?? 1,
                         label: {
                Text(status.title)
            }, currentValueLabel: {
                Text(status.subtitle)
            })
        }else {
            ProgressView{
                VStack {
                    Text(status.title)
                    Text(status.subtitle)
                }
            }
        }
    }
}

struct ToolbarProgressStyle:ProgressViewStyle{
    
    var isDeterminate:Bool
    
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing:5){
            VStack(alignment: .leading){
                configuration.label
                //configuration.currentValueLabel
                    .font(.footnote)
                    .foregroundColor(.red)
            }
            Group{
                if isDeterminate {
                    ZStack {
                               Circle()
                                   .stroke(.gray.opacity(0.5),lineWidth: 5)
                               Circle()
                                   .trim(from: 0, to: configuration.fractionCompleted ?? 0) // 1
                                   .stroke(.gray, lineWidth: 5)
                                   .rotationEffect(.degrees(-90))
                           }
                }else{
                    ProgressView()
                        .scaleEffect(0.7, anchor: .center)
                }
            }
        }
    }
    
    init(_ isDeterminate: Bool) {
        self.isDeterminate = isDeterminate
    }
}

#Preview {
    @State var st1 = StatusInfo.determinate20
    @State var st2 = StatusInfo.indeterinate1
    @State var st3 = StatusInfo.indeterinate2
    @State var st4 = StatusInfo.determinate80
    
    return NavigationStack{
        StatusProgressView(status: $st1)
        Divider()
        
        StatusProgressView(status: $st2)
        Divider()
        StatusProgressView(status: $st3)
            .progressViewStyle(ToolbarProgressStyle(st3.isDetermined))
        Divider()
        StatusProgressView(status: $st4)
            .progressViewStyle(ToolbarProgressStyle(st4.isDetermined))

    }
    .padding()
    .frame(width: 450, height: 350)
    .toolbar{
        StatusProgressView(status: $st1)
            .progressViewStyle(ToolbarProgressStyle(st1.isDetermined))
    }
    
}
