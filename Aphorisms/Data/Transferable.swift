//
//  Transferable.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/7/23.
//

import Foundation
import CoreTransferable
import UniformTypeIdentifiers
import CoreData

//extension Quote:Transferable{
//    
//    static public var transferRepresentation: some TransferRepresentation {
//        CodableRepresentation(contentType: .quote)
//    }
//    
//    
//}

extension UTType{
    static var quote = UTType(exportedAs:"")
}

//used for mpc
extension CodingUserInfoKey {
  static let managedObjectContext = CodingUserInfoKey(rawValue: "managedObjectContext")!
}

enum DecoderConfigurationError: Error {
  case missingManagedObjectContext
}

//class Author: NSManagedObject, Decodable{
//    
//    required convenience public init(from decoder: Decoder) throws {
//
//        //no context
//        guard let context = decoder.userInfo[CodingUserInfoKey.managedObjectContext] as? NSManagedObjectContext else {
//              throw DecoderConfigurationError.missingManagedObjectContext
//        }
//        
//        let container = try decoder.container(keyedBy: CodingK)
//        
//        self.init(context: context)
//        self.name =
//        
//        
//    }
//    
//    
//}
//
//extension Author:Encodable{
//    public func encode(to encoder: Encoder) throws {
//        <#code#>
//    }
//    
//    
//}
