//
//  Theme+CoreDataProperties.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 11/7/23.
//
//

import Foundation
import CoreData


extension Theme {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Theme> {
        return NSFetchRequest<Theme>(entityName: "Theme")
    }
    
    @NSManaged fileprivate var primitiveName:String?
    @objc public var name:String?{
        get{
            willAccessValue(forKey: #keyPath(Theme.name))
            let value = primitiveName
            didAccessValue(forKey: #keyPath(Theme.name))
            return value
        }
        set{
            willChangeValue(for: \.name)
            primitiveName = newValue
            nameFuzzy = newValue?.fuzzyString
            didChangeValue(for: \.name)
        }
    }
    
    //@NSManaged public var name: String?
    @NSManaged public var nameFuzzy: String?
    @NSManaged public var totalQuotes: Int64
    @NSManaged public var quotes: NSSet?

}

// MARK: Generated accessors for quotes
extension Theme {

    @objc(addQuotesObject:)
    @NSManaged public func addToQuotes(_ value: Quote)

    @objc(removeQuotesObject:)
    @NSManaged public func removeFromQuotes(_ value: Quote)

    @objc(addQuotes:)
    @NSManaged public func addToQuotes(_ values: NSSet)

    @objc(removeQuotes:)
    @NSManaged public func removeFromQuotes(_ values: NSSet)

}

extension Theme : Identifiable {

}


