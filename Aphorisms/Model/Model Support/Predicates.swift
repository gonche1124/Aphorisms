//
//  Predicates.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 6/23/24.
//

import SwiftUI
import SwiftData

//MARK: - Predicates
extension Predicate<Quote> : Hashable {
    public func hash(into hasher: inout Hasher){
        hasher.combine(self.description)
    }
}

extension Predicate<Quote>: Equatable {
    public static func == (lhs: Predicate<repeat each Input>, rhs: Predicate<repeat each Input>) -> Bool {
        return lhs.description == rhs.description
    }
}

//MARK: -
extension Author {
    
    static var allAuthors:FetchDescriptor<Author>{
        FetchDescriptor<Author>()
    }
    
    var quotesFetchDescriptor:FetchDescriptor<Quote>{
        FetchDescriptor<Quote>(predicate: self.quotesPredicate, sortBy:[SortDescriptor(\Quote.quoteText)])
    }
    
    var quotesPredicate:Predicate<Quote>{
        #Predicate<Quote>{ quote in
            (quote.author?.nameFuzzy) ?? "" == self.nameFuzzy
        }
    }
}

//MARK: -
extension Quote {
    
    static var allQuotes:FetchDescriptor<Quote>{
        FetchDescriptor<Quote>()
    }
    
    /// FetchedDescriptor for all quotes that are favorites.
    static var favoriteQuotes:FetchDescriptor<Quote>{
        FetchDescriptor<Quote>(predicate: #Predicate{$0.favorite})
    }
    
    static var allQuotesPredicate:Predicate<Quote>{
        #Predicate{ quote in true}
    }
    
    static var favoritesPredicate:Predicate<Quote>{
        #Predicate{ $0.favorite }
    }
}

//MARK: -
extension Tag {
    
    static var allTags:FetchDescriptor<Tag>{
        FetchDescriptor<Tag>()
    }
    
    var quotesFetchDescriptor:FetchDescriptor<Quote>{
        FetchDescriptor<Quote>(predicate: self.quotesPredicate, sortBy:[SortDescriptor(\Quote.quoteText)])
    }
    
    /// This thros an error, SwiftData nt ready yet???
    var quotesPredicate:Predicate<Quote>{
        
       
        
        return #Predicate<Quote>{ quote in
            
        
            //newE.evaluate(quote).contains{$0 == self.nameFuzzy}
            
            if let tagArray = quote.tags {
                tagArray.contains{
                    $0.nameFuzzy == self.nameFuzzy
                }
            } else {
                false
            }
           // quote.tags.flatMap{ $0.contains{$0.nameFuzzy == self.nameFuzzy}} ?? false
        }
    }
    
//    var quoteListID:[Quote]{
//        self.quoteList
//    }
}

//MARK: -
extension Theme {
    
    static var allThemes:FetchDescriptor<Theme>{
        FetchDescriptor<Theme>()
    }
    
    var quotesFetchDescriptor:FetchDescriptor<Quote>{
        FetchDescriptor<Quote>(predicate: self.quotesPredicate, sortBy:[SortDescriptor(\Quote.quoteText)])
    }
    
    /// Predicate for all the quotes that contain a theme.
    var quotesPredicate:Predicate<Quote>{
        return #Predicate<Quote>{ quote in
            quote.themes.contains {
                $0.nameFuzzy == self.nameFuzzy
            }
        }
    }
    
}
