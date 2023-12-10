//
//  StatusProgressView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/4/23.
//

import SwiftUI

extension ProgressView {
    
    /// Inits a Determinate progress bar based on a status struct
    init(determined status:StatusInfo) where Label == Text , CurrentValueLabel == Text{
        self.init(value:  status.current ?? 0, total: status.total ?? 1, label: {Text(status.title)}, currentValueLabel: {Text(status.subtitle)})
    }
    
    /// Inits based on a status info an indeterminate Progress.
    init(indeterminate status:StatusInfo) where Label == VStack<TupleView<(Text, Text)>>, CurrentValueLabel == EmptyView{
        self.init{
            VStack {
                Text(status.title)
                Text(status.subtitle)
            }
        }
    }
}


struct ToolBarProgressStatusView:View{
    
    @Binding var status:StatusInfo
    @State private var showInfo:Bool = false
    
    var body: some View{
        Button(action: {showInfo.toggle()}, label: {
            if status.isDetermined{
                CircleBar(fraction: status.currentProgress)
            }else {
                ProgressView()
            }
        })
        .scaleEffect(0.7, anchor: .center)
        .popover(isPresented: $showInfo, arrowEdge: .bottom){
            Group{
                status.isDetermined ? AnyView(ProgressView(determined: status)) : AnyView(indeterminedPopUpView)
            }
            .padding()
            .frame(width:220)
        }
    }
    
    var indeterminedPopUpView: some View{
        HStack(spacing:8){
            ProgressView()
            VStack(alignment: .leading){
                Text(status.title)
                Text(status.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}


struct StatusProgressView: View {
    
    @Binding var status:StatusInfo

    var body: some View {
        if status.isDetermined {
            ProgressView(determined: status)
        }else {
            ProgressView(indeterminate: status)
        }
    }
}

//circle for toolbar
private struct CircleBar:View{
    var fraction:CGFloat
    var pathColor:Color = .gray
    var lineWidth:CGFloat = 5
    
    var body: some View{
        ZStack{
            Circle()
                .stroke(pathColor.opacity(0.5),lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: fraction) // 1
                .stroke(pathColor, lineWidth: lineWidth)
                .rotationEffect(.degrees(-90))
        }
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
        Divider()
        StatusProgressView(status: $st4)

    }
    .padding()
    .frame(width: 650, height: 350)
    .toolbar{
        
        ToolBarProgressStatusView(status: $st1) //these is in the toolbar of the main app.
        ToolBarProgressStatusView(status: $st3)
        
        StatusProgressView(status: $st1)
        StatusProgressView(status: $st1)
    }
    
}
