//
//  Transferable.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/7/23.
//

import Foundation
import CoreTransferable
import UniformTypeIdentifiers

//extension Quote:Transferable{
//    
//    static public var transferRepresentation: some TransferRepresentation {
//        CodableRepresentation(contentType: .quote)
//    }
//    
//    
//}

extension UTType{
    static var quote = UTType(exportedAs:"com.gonche.aphorisms.quote")
}

//used for mpc
extension CodingUserInfoKey {
  static let managedObjectContext = CodingUserInfoKey(rawValue: "managedObjectContext")!
}

enum DecoderConfigurationError: Error {
  case missingManagedObjectContext
}

//extension Quote : Transferable{
//    static public var transferRepresentation: some TransferRepresentation{
//     
//        //
////        DataRepresentation(exportedContentType: .plainText){ log in
////            log
////        }
////        DataRepresentation(exportedContentType: .commaSeparatedText){ archive in
////            try archive.testCSV()
////        }
//        CodableRepresentation(contentType: .quote)
////        ProxyRepresentation(exporting: { item in
////            item.unwrappedQuoteText + " \nby " + item.unwrappedAuthorName
////        })
//        
//        
//        
//        CodableRepresentation(contentType: .plainText) // sing;e text with everything attributewise
//        //ProxyRepresentation(exporting: \.text)
////        FileRepresentation(
////            contentType: .utf8PlainText,
////            exporting: { note in SentTransferredFile(note.url) },
////            importing: { received in
////                let destination = URL(fileURLWithPath: <# ... #>)
////                try FileManager.default.copyItem(at: received.file, to: destination)
////                return Self.init(url: destination) })
////        }
//        
//    }
//          
//}
