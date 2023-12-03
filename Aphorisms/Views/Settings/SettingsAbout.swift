//
//  SettingsAbout.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI






struct SettingsAbout: View {
    
    @Environment(\.openURL) var openURL
    private var email:String = "gonche1123@aol.com"
    private var subject:String = "Get in Touch"
    
    
    var navTitle:String = String(localized: "Settings.About", comment:"Title for the about settings pane")
    
    let story:String = "Every Sunday in the local newspaper, there was a phrase or nugget of wisdom, or words of inspiration from a famous person. My grandmother would cut them out and keep them on a scrapbook, sharing them with me next time we saw each other.\n This inspired me to create Aphorisms. An app to store, categorize, order and keep a digital record of all the sayings you come accross that you want to keep or remember.\n This is to honor her."
    
    var body: some View {
        VStack {
            #if os(macOS)
            Image(nsImage: NSImage(named: "AppIcon") ?? NSImage())
            #elseif os(iOS)
            Image(uiImage: UIImage(named: "AppIcon") ?? UIImage())
            #endif
            
            Text(story)
                .multilineTextAlignment(.leading)
                .font(.subheadline)
                .padding()
            
            Button(action: sendEmail, label: {
                Label("Contact Me", systemImage: "envelope.circle.fill")
            })
            
        }
        .padding()
        .navigationTitle(navTitle)
        
    }
    
    func sendEmail(){
        let urlString = "mailto:\(email)?subject=\(subject.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? "")"
        guard let url = URL(string: urlString) else {return}
        
        openURL(url){ accepted in
            if !accepted {
                print("This device does not suppoert email")
            }
        }
    }
}

#Preview {
    NavigationStack{
        SettingsAbout()
            .frame(width: 300, height: 300)
    }
    
}
