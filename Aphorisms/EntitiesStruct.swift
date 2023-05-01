//
//  EntitiesStruct.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 4/30/23.
//

import Foundation

//MARK: - MOCK Data
let loremIpsumList = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce facilisis ligula arcu, sollicitudin consectetur erat elementum ut. Integer consequat imperdiet efficitur. Duis libero enim, commodo in ligula nec, pharetra vulputate metus. Aenean pharetra, velit in vulputate posuere, sem leo laoreet nunc, in imperdiet ex enim non diam. Integer efficitur volutpat orci, non egestas velit laoreet ac Vestibulum imperdiet id mauris rhoncus convallis. Nam molestie ultricies sem convallis maximus. Sed ligula lorem, maximus nec finibus quis, fermentum sed tortor".components(separatedBy: " ")
let loremIpsumAuthorList = "Shelby Howell Jason Davis Donald Johnson Kathryn Todd Nicole Gordon Michael Johnson Stacy Griffith Gabriel Banks Kelly Munoz Glenda Castro David Bradshaw Rebecca Crawford".components(separatedBy: " ")
let loremIpsumTheme = "Boy Scouts+Crypto Currency+Slavery+Police+Sharks+Shipwrecks+Tennis+Americans+Swings+Tigers+Cycling+Jewelry".components(separatedBy: "+")
let loremIpsumTags = "Weaving+Sheep+Skating+Ostriches+Pipes+Communism+Giants+Zebras+Boxing+Police+Soccer+Lighters".components(separatedBy: "+")
let totTags = [3,5,1,2,4]
let totWords = [25, 35, 45, 55, 65, 50, 40, 30]

let mockQuotes = (1..<300).map{ item in
    let au = Author(name: Array(loremIpsumAuthorList.shuffled().prefix(2)).joined(separator:" "))
    let to = Theme(name: loremIpsumTheme.randomElement() ?? "Empty")
    let tg = loremIpsumTags.shuffled().prefix(totTags.randomElement() ?? 1).map{Tag(name: $0)}
    let qt = loremIpsumList.shuffled().prefix(totWords.randomElement() ?? 10).joined(separator: " ")
    
    let quote = Quote(quoteText: qt, author: au, theme: to, tags: tg)
    return quote
}

//NOTES: Hashable for NavigationLink to work
//NOTES Identifiable for ForEach to work

//MARK: -
struct Quote:Hashable{
    var quoteText:String
    var author:Author
    var theme:Theme
    var tags:[Tag]
}

extension Quote:Identifiable{
    var id:Self{
        return self
    }
}

//Convinience getters
extension Quote{
    /// Shortcut for the authors name
    var authorName:String{
        self.author.name
    }
    
    /// Shortcut for the theme
    var themeName:String{
        self.theme.name
    }
}

//MARK: -
//MARK: Auhtor
//Author
struct Author:Hashable{
    var name:String
    var quotePredicate:NSPredicate{
        return NSPredicate(format: "name CONTAINS[cd] %@", name)
    }
}

extension Author:Identifiable{
    var id:Self{
        return self
    }
    
    //TODO: Implement through Core Data.
    var totalItems:Int{
        return 33
    }
    
    //TODO: Implement through Core Data
    var listOfThemes:[Theme]{
        Array(Array(Set(mockQuotes.map{$0.theme}).shuffled()).prefix(totTags.randomElement() ?? 2)) //.prefix(totTags.randomElement() ?? 2)
    }
    
    //TODO: Extractto make more efficient
    var stringOfThemes:String{
        let max = 5
        if max - self.listOfThemes.count < 0 {
            return self.listOfThemes.map{$0.name}.formatted(.list(type: .and, width: .standard))
        }else{
            let diff = self.listOfThemes.count - max
            var newA = self.listOfThemes.map{$0.name}
            let test = newA.formatted(.list(type: .and, width: .standard))
            return test//.formatted(.list(type: .and, width: .standard))
        }
        //self.listOfThemes.map{$0.name}.formatted(.list(type: .and, width: .standard))
    }
}

//MARK: -
//MARK: Theme
struct Theme:Hashable{
    var name:String
    var quotePredicate:NSPredicate{
        return NSPredicate(format: "name CONTAINS[cd] %@", name)
    }
}

extension Theme:Identifiable{
    var id:Self{
        return self
    }
    
    //TODO: Implement through Core Data.
    var totalItems:Int{
        return 33
    }
    
    //TODO: Implekent through Core Data.
    var listOfAuthors:[Author]{
        Array(Array(Set(mockQuotes.map{$0.author}).shuffled()).prefix(totTags.randomElement() ?? 2)) //.prefix(totTags.randomElement() ?? 2)
    }
    
    //TODO: Remove formatter so is more energy efficient.
    //TODO: Extractto make more efficient
    var stringOfAuthors:String{
        let max = 5
        if max - self.listOfAuthors.count < 0 {
            return self.listOfAuthors.map{$0.name}.formatted(.list(type: .and, width: .standard))
        }else{
            let diff = self.listOfAuthors.count - max
            var newA = self.listOfAuthors.map{$0.name}
            let test = newA.formatted(.list(type: .and, width: .standard))
            return test//.formatted(.list(type: .and, width: .standard))
        }
        //self.listOfThemes.map{$0.name}.formatted(.list(type: .and, width: .standard))
    }
}

//MARK: -
//MARK: Tag
struct Tag:Hashable{
    var name:String
    var quotePredicate:NSPredicate{
        return NSPredicate(format: "name CONTAINS[cd] %@", name)
    }
}

extension Tag:Identifiable{
    var id:Self{
        return self
    }
}
