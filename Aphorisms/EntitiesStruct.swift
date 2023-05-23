//
//  EntitiesStruct.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/30/23.
//

import Foundation
import GoncheLibrary

//MARK: - MOCK Data
//let loremIpsumList = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce facilisis ligula arcu, sollicitudin consectetur erat elementum ut. Integer consequat imperdiet efficitur. Duis libero enim, commodo in ligula nec, pharetra vulputate metus. Aenean pharetra, velit in vulputate posuere, sem leo laoreet nunc, in imperdiet ex enim non diam. Integer efficitur volutpat orci, non egestas velit laoreet ac Vestibulum imperdiet id mauris rhoncus convallis. Nam molestie ultricies sem convallis maximus. Sed ligula lorem, maximus nec finibus quis, fermentum sed tortor".components(separatedBy: " ")
//let loremIpsumAuthorList = "Shelby Howell Jason Davis Donald Johnson Kathryn Todd Nicole Gordon Michael Johnson Stacy Griffith Gabriel Banks Kelly Munoz Glenda Castro David Bradshaw Rebecca Crawford".components(separatedBy: " ")
//let loremIpsumTheme = "Boy Scouts+Crypto Currency+Slavery+Police+Sharks+Shipwrecks+Tennis+Americans+Swings+Tigers+Cycling+Jewelry".components(separatedBy: "+")
//let loremIpsumTags = "Weaving+Sheep+Skating+Ostriches+Pipes+Communism+Giants+Zebras+Boxing+Police+Soccer+Lighters".components(separatedBy: "+")
//let totTags = [3,5,1,2,4]
//let totWords = [25, 35, 45, 55, 65, 50, 40, 30]
//
//let mockQuotes = (1..<300).map{ item in
//    let au = AuthorStruct(name: Array(loremIpsumAuthorList.shuffled().prefix(2)).joined(separator:" "))
//    let to = ThemeStruct(name: loremIpsumTheme.randomElement() ?? "Empty")
//    let tg = loremIpsumTags.shuffled().prefix(totTags.randomElement() ?? 1).map{TagStruct(name: $0)}
//    let qt = loremIpsumList.shuffled().prefix(totWords.randomElement() ?? 10).joined(separator: " ")
//
//    let quote = QuoteStruct(quoteText: qt, favorite:false,author: au, topic: to, tags: tg)
//    return quote
//}



//NOTES: Hashable for NavigationLink to work
//NOTES Identifiable for ForEach to work
//MARK: -
struct QuoteStruct:Hashable{
    var quoteText:String
    var favorite:Bool = false
    var author:AuthorStruct
    var topic:ThemeStruct
    var tags:[TagStruct]
}

extension QuoteStruct: Decodable{
    
    enum CodingKeys: String, CodingKey {
            case quoteText
            case author
            case topic
            case tags
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        
        quoteText = try values.decode(String.self, forKey: .quoteText)
        author = try values.decode(AuthorStruct.self, forKey: .author)
        topic  = try values.decode(ThemeStruct.self, forKey: .topic)
        tags = try values.decode([TagStruct].self, forKey:.tags)
        favorite = false
        
    }
}

extension QuoteStruct:Identifiable{
    var id:Self{
        return self
    }
    
    /// Empty Theme
    static var empty:Self{
        QuoteStruct(quoteText: "", favorite: false, author: .empty, topic: .empty, tags: [])
    }
}


//Convinience getters
extension QuoteStruct{
    /// Shortcut for the authors name
    var authorName:String{
        self.author.name
    }
    
    /// Shortcut for the theme
    var themeName:String{
        self.topic.name
    }
}

//extension QuoteStruct:Codable{}

//MARK: -
//MARK: Auhtor
//Author
struct AuthorStruct:Hashable{
    var name:String
//    var quotePredicate:NSPredicate{
//        return NSPredicate(format: "name CONTAINS[cd] %@", name)
//    }
}

extension AuthorStruct:Identifiable{
    var id:Self{
        return self
    }
    
    /// Empty Theme
    static var empty:Self{
        AuthorStruct(name: "")
    }
    
    //TODO: Implement through Core Data.
//    var totalItems:Int{
//        return 33
//    }
    
    //TODO: Implement through Core Data
//    var listOfThemes:[ThemeStruct]{
//        Array(Array(Set(mockQuotes.map{$0.topic}).shuffled()).prefix(totTags.randomElement() ?? 2)) //.prefix(totTags.randomElement() ?? 2)
//    }
}

extension AuthorStruct:Codable{}

//MARK: -
//MARK: Theme
struct ThemeStruct:Hashable{
    var name:String
//    var quotePredicate:NSPredicate{
//        return NSPredicate(format: "name CONTAINS[cd] %@", name)
//    }
}

extension ThemeStruct:Identifiable{
    var id:Self{
        return self
    }
    
    /// Empty Theme
    static var empty:Self{
        ThemeStruct(name: "")
    }
    
    //TODO: Implement through Core Data.
//    var totalItems:Int{
//        return 33
//    }
    
    //TODO: Implekent through Core Data.
//    var listOfAuthors:[AuthorStruct]{
//        Array(Array(Set(mockQuotes.map{$0.author}).shuffled()).prefix(totTags.randomElement() ?? 2)) //.prefix(totTags.randomElement() ?? 2)
//    }
}

extension ThemeStruct:Codable{}

//MARK: -
//MARK: Tag
struct TagStruct:Hashable{
    var name:String
    var quotePredicate:NSPredicate{
        return NSPredicate(format: "name CONTAINS[cd] %@", name)
    }
}

extension TagStruct:Identifiable{
    var id:Self{
        return self
    }
    
    /// Empty Theme
    static var empty:Self{
        TagStruct(name: "")
    }
}

extension TagStruct:Codable{}
