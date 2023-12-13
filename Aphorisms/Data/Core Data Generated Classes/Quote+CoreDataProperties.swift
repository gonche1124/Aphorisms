//
//  Quote+CoreDataProperties.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 12/11/23.
//
//

import Foundation
import CoreData


extension Quote {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Quote> {
        return NSFetchRequest<Quote>(entityName: "Quote")
    }

    @NSManaged public var favorite: Bool
    //@NSManaged public var quoteText: String?
    //Custom accessors and getters to update fuzzy logic
    @NSManaged fileprivate var primitiveQuoteText:String?
    @objc public var quoteText:String?{
        get{
            willAccessValue(forKey: #keyPath(Quote.quoteText))
            let value = primitiveQuoteText
            didAccessValue(forKey: #keyPath(Quote.quoteText))
            return value
        }
        set{
            willChangeValue(for: \.quoteText)
            primitiveQuoteText = newValue
            quoteTextFuzzy = newValue?.fuzzyString
            didChangeValue(for: \.quoteText)
        }
    }
    @NSManaged public var quoteTextFuzzy: String?
    @NSManaged public var authorName: String?
    @NSManaged public var author: Author?
    @NSManaged public var tags: NSSet?
    @NSManaged public var themes: NSSet?

}

// MARK: Generated accessors for tags
extension Quote {

    @objc(addTagsObject:)
    @NSManaged public func addToTags(_ value: Tag)

    @objc(removeTagsObject:)
    @NSManaged public func removeFromTags(_ value: Tag)

    @objc(addTags:)
    @NSManaged public func addToTags(_ values: NSSet)

    @objc(removeTags:)
    @NSManaged public func removeFromTags(_ values: NSSet)

}

// MARK: Generated accessors for themes
extension Quote {

    @objc(addThemesObject:)
    @NSManaged public func addToThemes(_ value: Theme)

    @objc(removeThemesObject:)
    @NSManaged public func removeFromThemes(_ value: Theme)

    @objc(addThemes:)
    @NSManaged public func addToThemes(_ values: NSSet)

    @objc(removeThemes:)
    @NSManaged public func removeFromThemes(_ values: NSSet)

}

extension Quote : Identifiable {

}
