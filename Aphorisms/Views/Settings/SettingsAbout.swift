//
//  SettingsAbout.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/22/23.
//

import SwiftUI



extension Bundle {
    #if os(iOS)
      var icon: UIImage? {
        
        if let icons = infoDictionary?["CFBundleIcons"] as? [String: Any],
           let primary = icons["CFBundlePrimaryIcon"] as? [String: Any],
           let files = primary["CFBundleIconFiles"] as? [String],
           let icon = files.last
        {
          return UIImage(named: icon)
        }
        
        return nil
      }
    #endif
}


struct SettingsAbout: View {
    
    @Environment(\.openURL) var openURL
    
    var navTitle:String = String(localized: "Settings.About", comment:"Title for the about settings pane")
    
    let story:String = String(localized: "Settings.About.story")
    
    var body: some View {
        VStack {
            #if os(macOS)
            Image(nsImage: NSImage(named: "AppIcon") ?? NSImage())
            #elseif os(iOS)
            Image(uiImage: Bundle.main.icon ?? UIImage())
                .resizable()
                .scaledToFill()
                .frame(width: 150, height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                
            #endif
            
            Text(story)
                .multilineTextAlignment(.leading)
                .lineLimit(nil)
                .padding()
            
            Button(action: sendEmail, label: {
                Label("Contact Me", systemImage: "envelope.circle.fill")
            })
            .buttonStyle(.borderedProminent)
            .padding()
            
        }
        .padding()
        .navigationTitle(navTitle)
        
    }
    
    //Opens th eail ap and send it to
    func sendEmail(){
        let localizedSubject = String(localized: "Settings.About.emailSubject")
        guard let subject = localizedSubject.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) else {return}
        let urlString = "mailto:gonche1123@aol.com?subject=\(subject)"
        guard let url = URL(string: urlString) else {return}
        
        openURL(url){ accepted in
            if !accepted {
                print("This device does not support email")
            }
        }
    }
}

#Preview {
    NavigationStack{
        SettingsAbout()
            //.frame(width: 300, height: 300)
    }
    
}
