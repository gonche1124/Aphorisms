//
//  StatusProgressView.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/4/23.
//

import SwiftUI

struct ToolBarProgressStatusView:View{
    
    @Binding var status:StatusInfo
    @State private var showInfo:Bool = false
    
    var isDetermined:Bool{
        status.isDetermined
    }
    var fraction:CGFloat {
        status.currentProgress
    }
    
    var body: some View{
        Button(action: {showInfo.toggle()}, label: {
            if isDetermined{
                CircleBar(fraction: fraction)
            }else {
                ProgressView()
            }
        })
        .scaleEffect(0.7, anchor: .center)
        .popover(isPresented: $showInfo, arrowEdge: .bottom){
           
            Group{
                isDetermined ? AnyView(determinedPopUpView) : AnyView(indeterminedPopUpView)
            }
            .padding()
            .frame(width:220)
            
            
        }
       
    }
    
    var determinedPopUpView: some View{
        ProgressView(value: status.current ?? 0,
                     total: status.total ?? 1,
                     label: {
            Text(status.title)
        }, currentValueLabel: {
            Text(status.subtitle)
        })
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

struct ToolbarProgressStyle:ProgressViewStyle{
    
    var isDeterminate:Bool
    
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing:5){
            Group{
                if isDeterminate {
                    CircleBar(fraction: configuration.fractionCompleted ?? 1)
                        .scaleEffect(0.8, anchor: .center)
                }else{
                    ProgressView()
                        .scaleEffect(0.7, anchor: .center)
                }
            }
            .border(.blue)
            
            VStack(alignment: .leading){
                configuration.label
                configuration.currentValueLabel
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
            .border(.red)
       
        }
    }
    
    init(_ isDeterminate: Bool) {
        self.isDeterminate = isDeterminate
    }
}

struct ToolbarProgressStyle2:ProgressViewStyle{
    
    var isDeterminate:Bool
    
    @State private var showInfo:Bool = false
    
    func makeBody(configuration: Configuration) -> some View {
        
        Button(action: {showInfo.toggle()}, label: {
            Group{
                if isDeterminate {
                    CircleBar(fraction: configuration.fractionCompleted ?? 1, lineWidth: 5)
                        .scaleEffect(0.7, anchor: .center)
                        //.scaleEffect(1.5, anchor: .center)
                }else{
                    ProgressView()
                        .scaleEffect(0.7, anchor: .center)
                }
            }
        })
        .popover(isPresented: $showInfo , arrowEdge: .bottom){
            VStack(alignment: .leading){
                configuration.label
                configuration.currentValueLabel
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
            .border(.red)
            Text("hello")
                .padding()
        }
        
       
    }
    
    init(_ isDeterminate: Bool) {
        self.isDeterminate = isDeterminate
    }
}


extension ProgressViewStyle where Self == ToolbarProgressStyle2 {
    static func toolBar(_ isDeterminate:Bool)-> Self{
        return .init(isDeterminate)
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
            .progressViewStyle(ToolbarProgressStyle2(st3.isDetermined))
        Divider()
        StatusProgressView(status: $st4)
            .progressViewStyle(.toolBar(true))
            //.progressViewStyle(ToolbarProgressStyle2(st4.isDetermined))

    }
    .padding()
    .frame(width: 650, height: 350)
    .toolbar{
        
        ToolBarProgressStatusView(status: $st1)
        ToolBarProgressStatusView(status: $st3)
        
        StatusProgressView(status: $st1)
            .progressViewStyle(.toolBar(false))
        StatusProgressView(status: $st1)
            .progressViewStyle(.toolBar(true))
            //.progressViewStyle(ToolbarProgressStyle(st1.isDetermined))
            //.frame(width: 50)
    }
    
}
