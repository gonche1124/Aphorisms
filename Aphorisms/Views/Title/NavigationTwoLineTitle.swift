//
//  NavigationTwoLineTitle.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/4/23.
//

import Foundation
import SwiftUI


//adds a 2 line navigation title that is platform specific
//struct AdjustbleNavigationTwoLineTitle:ViewModifier{
//    
//    var title:String
//    var subtitle:String
//    
//    func body(content:Content) -> some View {
//        content
//        #if os(macOS)
//            .navigationTitle(title)
//            .navigationSubtitle(subtitle)
//        #elseif os(iOS)
//            .toolbar {
//                ToolbarItem(placement: .principal) { //navigationBarLeading, STATTUS
//                    VStack(alignment: .center) {
//                        Text(title)
//                            .font(.headline)
//                            
//                        Text(subtitle)
//                            .font(.subheadline)
//                            .foregroundColor(.secondary)
//                    }
//                }
//            }
//        #endif
//    }
//}
//
//extension View{
//    
//    /// Adds a 2 line Navigation title depending on the platform.
//    func responsiveNavigationTitle(_ title:String = "", subtitle:String = "")-> some View{
//        modifier(AdjustbleNavigationTwoLineTitle(title: title, subtitle: subtitle))
//    }
//}
