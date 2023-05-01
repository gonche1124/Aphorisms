//
//  Utilities.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/29/23.
//

import Foundation
import Swift
import SwiftUI

//MARK: -
//MARK: Preview helper for different devices
enum BasePreviewType:String, CaseIterable{
    case iPhone, iPadMini, Mac, iPadAir, tv, watch
    
    var device:PreviewDevice{
         
        switch self {
        case .iPhone:
            return PreviewDevice(rawValue:"iPhone 14")
        case .iPadMini:
            return PreviewDevice(rawValue:"iPad mini (6th generation)")
        case .iPadAir:
            return PreviewDevice(rawValue:"iPad Air (5th generation)")
        case .Mac:
             return PreviewDevice(rawValue:"Mac")
        case .tv:
            return PreviewDevice(rawValue:"Apple TV 4K (3rd generation)")
        case .watch:
            return PreviewDevice(rawValue:"Apple Watch Series 8 (41mm)")
        }
    }
    
    var title:String{
        self.rawValue
    }
    
    var base:[BasePreviewType]{
        return [.Mac, .iPhone, .iPadMini]
    }
}

extension View{

    func previewOn(_ previewType:BasePreviewType) -> some View{
        self
            .previewDevice(previewType.device)
            .previewDisplayName(previewType.title)
    }
    
}

//MARK: - 
//Extension to convert String class to Identifiable.
// https://stackoverflow.com/questions/67977092/swiftui-initialzier-requires-string-conform-to-identifiable
extension String:Identifiable{
    public typealias ID = Int
    public var id: Int {
        return hash
    }
}

//MARK: -
//TODO: Cusotm list based on max elements.
//Custom list formatters
//struct WrappedList:ListFormatStyle<Style:FormStyle, Array<String>> {
//
//}
//extension ListFormatStyle{
//
//    init(type: ListFormatStyle.ListType, width:ListFormatStyle.Width, maxItems:Int){
//
//    }
//
//}

