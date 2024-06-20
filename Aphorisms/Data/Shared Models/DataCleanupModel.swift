////
////  ModelRules.swift
////  Aphorisms
////
////  Created by Andres Gonzalez Casabianca on 11/1/23.
////
//
//import Foundation
//import Swift
//import OSLog
//import NaturalLanguage
//import SwiftData
//import SwiftUI
//
////ctor DataModel {
////    struct TransactionAuthor {
////        static let widget = "widget"
////    }
////
////    static let shared = DataModel()
////    private init() {}
////    
////    nonisolated lazy var modelContainer: ModelContainer = {
////        let modelContainer: ModelContainer
////        do {
////            modelContainer = try ModelContainer(for: Trip.self)
////        } catch {
////            fatalError("Failed to create the model container: \(error)")
////        }
////        return modelContainer
////    }()
////}
//
////actor DataCleanupModel {
////    
////    var isCleaningData:Bool = false
////    var progressStatus:StatusInfo = StatusInfo()
////    
////    
////    //Author Rules
////    var authorRules:[RegexRule] =
////            [RegexRule(title: "Starts with Dash", pattern: #"^-"#, description: "Removes dashes at the start of the name"),
////             RegexRule(title: "Starts with doule quotes", pattern: #"^""#, description: "Removes double quotes at the start of the name"),
////             RegexRule(title: "Ends with doule quotes", pattern: #""$"#, description: "Removes double quotes at the end of the name"),
////             RegexRule(title: "Parenthesis at beginning ", pattern: #"^\(.*\)[\, ]*"#, description: "Removes words inside parenthesis at start of name"),
////             RegexRule(title: "Biblical Verses", pattern: #" [\d]{1,2}: ?[\d]{1,2}-?[\d]*"#, description: "Removes the trailing verses of biblica references")]
////    
////    //Theme Rules
////    var themeRules:[RuleWrapper] =
////    [RuleWrapper("Multiple Themes", splitWord: " and ", description: "Splits themes that are combined by the AND connector"),
////     RuleWrapper("Lexical Reduction", tagger: .lexicalClass, description: "Uses lexical classes to identify the words e.g. Noun, Adverb, Adjetive and then simplifies the theme"),
////     RuleWrapper(titleForDistance: "testing distance fixing", descriuption: "njwe bew hjb fjdf m")
////     ]
////}
//
//
//
////@MainActor
////@Observable
//extension DataCleanupModel{
//    
//    //let bgMOC = PersistenceController.shared.container.newBackgroundContext()
//    
//    //State
////    var isCleaningData:Bool = false
////    var progressStatus:StatusInfo = StatusInfo()
////    
////    
////    //Author Rules
////    var authorRules:[RegexRule] =
////            [RegexRule(title: "Starts with Dash", pattern: #"^-"#, description: "Removes dashes at the start of the name"),
////             RegexRule(title: "Starts with doule quotes", pattern: #"^""#, description: "Removes double quotes at the start of the name"),
////             RegexRule(title: "Ends with doule quotes", pattern: #""$"#, description: "Removes double quotes at the end of the name"),
////             RegexRule(title: "Parenthesis at beginning ", pattern: #"^\(.*\)[\, ]*"#, description: "Removes words inside parenthesis at start of name"),
////             RegexRule(title: "Biblical Verses", pattern: #" [\d]{1,2}: ?[\d]{1,2}-?[\d]*"#, description: "Removes the trailing verses of biblica references")]
////    
////    //Theme Rules
////    var themeRules:[RuleWrapper] =
////    [RuleWrapper("Multiple Themes", splitWord: " and ", description: "Splits themes that are combined by the AND connector"),
////     RuleWrapper("Lexical Reduction", tagger: .lexicalClass, description: "Uses lexical classes to identify the words e.g. Noun, Adverb, Adjetive and then simplifies the theme"),
////     RuleWrapper(titleForDistance: "testing distance fixing", descriuption: "njwe bew hjb fjdf m")
////     ]
//        
////        Rules.split(SplitRule(title: "Multiple Themes", splitWord: " and ", description: "Splits themes that are combined by the AND connector")),
////     Rules.nlp(NLPRule(title: "Lexical Reduction", tagScheme: .lexicalClass, description: "Uses lexical classes to identify the words e.g. Noun, Adverb, Adjetive and then simplifies the theme"))]
//    
//    //MARK: -
//    
//    func processRules(){
//        
//        //get the total rules to process
//        let totalRules = (authorRules.filter{$0.isActive}.count, themeRules.filter{$0.isActive}.count)
//        self.progressStatus.title = "Processing rules"
//        self.progressStatus.total = Double(totalRules.0 + totalRules.1)
//        self.progressStatus.subtitle = "Processing \(self.progressStatus.total ?? 0) rules"
//        self.isCleaningData = true
//
//        Task{
//            defer {
//                Task { @MainActor in
//                    self.isCleaningData = false
//                }
//            }
//  
//            // process Author rules
//            let authorRulesToApply = authorRules.filter{$0.isActive == true}
//            await  bgMOC.perform {
//                for (i,rule) in authorRulesToApply.enumerated(){
//                    
//                    //Logging & UI
//                    Logger.ruleLogger.info("==Applying \(rule.title) to author with regex: \(rule.pattern)")
//                    self.updateprogress(current: Double(i) ,subtitle: "Processing rule \(i) out of \(self.progressStatus.total ?? 0)")
//                    
//                    //process
//                    if let regexPattern = try? Regex(rule.pattern) {
//                        let tot = self.applyRegex(regexPattern, for: Author.self, updating: \.name, in: self.bgMOC)
//                        Logger.ruleLogger.info("==Changed: \(tot)")
//                        
//                        //Saves changes
//                        do{
//                            try self.bgMOC.save()//bgMOC.saveIfNeeded()
//                        }catch let error as NSError{
//                            print(error.localizedDescription)
//                        }
//                    }
//                }
//            }
//            
//            // Process Theme Rules
//            let themesRulesToApply = themeRules.filter{$0.isActive == true}
//            await bgMOC.perform{ [self] in
//                for (j,item) in themesRulesToApply.enumerated(){
//                    //UI ipdates
//                    updateprogress(current: Double(totalRules.0+j), subtitle: "Processing rule \(totalRules.0+j) out of \(self.progressStatus.total ?? 0)")
//                                    
//                    switch item.rule {
//                    case .regex(let string):
//                        print("\(string)")
//                    case .nlp(let tagger):
//                        Logger.ruleLogger.info("==Applying \(item.title) to theme using Tagger: \(tagger.rawValue)")
//                        let tot = applyLexicalRules(for: Theme.self, updating: \.name, in: bgMOC)
//                        Logger.ruleLogger.info("==Changed: \(tot) themes")
//                    case .split(let splitWord):
//                        Logger.ruleLogger.info("==Applying \(item.title) to theme using splitWord: \(splitWord)")
//                        let (tot, totNew) = splitElements(by: splitWord, for: Theme.self, updating: \.name, in: bgMOC)
//                        Logger.ruleLogger.info("==Changed: \(tot) and added: \(totNew)")
//                    case .other(_):
//                        self.testing(in: bgMOC)
//                    }
//                    
//                    //Saves changes
//                    do{
//                        try bgMOC.saveIfNeeded()
//                    }catch let error as NSError{
//                        print(error.localizedDescription)
//                    }
//                }
//            }
//            
//            
//            await bgMOC.perform{ [self] in
//                let importer = Importer(context: bgMOC)
//                importer.mergeDuplicatesSync(in: bgMOC)
//                
//                do{
//                    try bgMOC.save()
//                }catch let error as NSError{
//                    print(error.localizedDescription)
//                }
//            }
//        }
//    }
//    
//    /// generic fuvtion to substitute a match in a string with ""
//    func applyRegex<T>(_ regex:Regex<AnyRegexOutput>, for managedObjectType:T.Type,updating:WritableKeyPath<T, String?>, in moc:ModelContext) -> Int
//    where T:NSManagedObject{
//        
//        //Check something matches
//        guard let entities = getEntitiesToApplyRule(for: managedObjectType, in: moc) else {
//            print("no matches in entities")
//            return 0
//        }
//        
//        
//        //update values
//        var counter = 0
//        for var item in entities {
//            if let name = item[keyPath: updating], name.contains(regex){
//                let newName = name.replacing(regex, with: "")
//                item[keyPath: updating] = newName
//                counter = counter + 1
//                Logger.ruleLogger.info("\(name)-->\(newName)")
//            }
//        }
//        return counter
//    }
//    
//    /// Splits the element by the separator and adds it to the quote.
//    func splitElements<T>(by splitString:String, for managedObjectType:T.Type, updating:WritableKeyPath<T, String?>, in moc:ModelContext) -> (Int, Int)
//    where T:NSManagedObject{
//        
//        guard let entities = getEntitiesToApplyRule(for: managedObjectType, in: moc), !entities.isEmpty else {
//            return (0,0)
//        }
//        
//        //Iterate over entities and split them up
//        var counter = 0
//        var newElements = 0
//        for var entity in entities{
//            if let name = entity[keyPath: updating], name.lowercased().contains(splitString){
//                let components = name.lowercased().components(separatedBy: splitString)
//                Logger.ruleLogger.info("Splitting: \(name) into: \(components.joined(separator: " ,"))")
//                for (n, newName)  in components.enumerated() {
//                    if n == 0 {
//                        entity[keyPath: updating] = newName.capitalized
//                    }else{
//                        //CReate new entity and add the relatiionships.
//                        let newEntity = managedObjectType.init(context: moc)
//                        newEntity.setValue(newName.capitalized, forKey: "name")
//                        //newEntity.setValue(newName.fuzzyString, forKey: "nameFuzzy")
//                        if let quoteArray = entity.value(forKey: "quotes") as? Set<Quote>{
//                            newEntity.setValue(quoteArray, forKey: "quotes")
//                        }
//                        newElements = newElements + 1
//                    }
//                }
//                counter = counter + 1
//            }
//        }
//        return (counter, newElements)
//    }
//    
//    /// Appliy Lexical rules to the entities that have more than one name. Uses NLP
//    func applyLexicalRules<T>(for managedObjectType:T.Type, updating:WritableKeyPath<T, String?>,in moc:ModelContext)->Int
//    where T:NSManagedObject{
//        
//        guard let entities = getEntitiesToApplyRule(for: managedObjectType, in: moc) else {
//            return 0
//        }
//        
//        //Creates tagger and processes the data in LOWERCASE to help it out. See "Amazing Friend vs Amazing friend vs amazing friend" for an example
//        var counter = 0
//        let tagger = NLTagger(tagSchemes: [.lexicalClass])
//        let options : NLTagger.Options = [.omitPunctuation, .omitWhitespace]
//        for var entity in entities{
//            if let name = entity[keyPath: updating], name.split(separator: " ").count > 1{
//                var lexicalArray = [(String, NLTag)]() //array to hold them
//                tagger.string = name.lowercased()
//                tagger.enumerateTags(in: name.startIndex..<name.endIndex, unit: .word, scheme: .lexicalClass, options: options){ tag, tokenRange in
//                    if let tag = tag {
//                        lexicalArray.append((String(name[tokenRange]),tag))
//                    }
//                    return true
//                }
//                
//                //Apply rule and resolver:
//                if let newName = resolve(lexicalTagArray: lexicalArray){
//                    counter = counter + 1
//                    entity[keyPath: updating] = newName
//                }
//            }
//               
//        }
//        return counter
//    }
//    
// 
//    // Apply individual rules depending on the structure.
//    private func resolve(lexicalTagArray list:[(String, NLTag)])->String?{
//        
//        //2 elements in list.
//        if list.count == 2, let firstElement = list.first, let secondElement = list.second {
//            
//            switch (firstElement.1, secondElement.1){
//            case (.adjective, .noun), (.adjective, .verb), (.adjective, .adjective), (.adjective, .preposition):
//                Logger.ruleLogger.info("Fixing name: (\(list.map{$0.0+":"+$0.1.rawValue}.joined(separator: "-"))) into \(secondElement.0)")
//                return secondElement.0
////            case (.adjective, .verb):
////                Logger.ruleLogger.info("Fixing name: (\(list.map{$0.0+":"+$0.1.rawValue}.joined(separator: "-"))) into \(secondElement.0)")
////                return secondElement.0
//            case (.adjective, .adverb):
//                Logger.ruleLogger.info("Fixing name: (\(list.map{$0.0+":"+$0.1.rawValue}.joined(separator: "-"))) into \(firstElement.0)")
//                return firstElement.0
//            
//            case (.verb, .noun), (.verb, .adjective): //TODO: more research into this case?
//                Logger.ruleLogger.info("Fixing name: (\(list.map{$0.0+":"+$0.1.rawValue}.joined(separator: "-"))) into \(secondElement.0)")
//                return secondElement.0
//            case (.verb, .pronoun), (.verb, .preposition):
//                Logger.ruleLogger.info("Fixing name: (\(list.map{$0.0+":"+$0.1.rawValue}.joined(separator: "-"))) into \(firstElement.0)")
//                return firstElement.0
//                
//            case (.determiner, .noun), (.determiner, .adjective), (.determiner, .adverb):
//                Logger.ruleLogger.info("Fixing name: (\(list.map{$0.0+":"+$0.1.rawValue}.joined(separator: "-"))) into \(secondElement.0)")
//                return secondElement.0
//            
//            case (.pronoun, .verb):
//                Logger.ruleLogger.info("Fixing name: (\(list.map{$0.0+":"+$0.1.rawValue}.joined(separator: "-"))) into \(secondElement.0)")
//                return secondElement.0
//           
//            default:
//                print("No matches yet for: ")
//                //allthrough
//            }
//            
//        }
//        
//        //(noun--preposition--noun) ---> Drop the preposition and split the word.
//        
//        Logger.ruleLogger.info("Tagging name: \(list.map{$0.0}.joined(separator: " ")) ----> (\(list.map{$0.1.rawValue}.joined(separator: "--")))")
//        return list.map{$0.0}.joined(separator: " ")
//        
//        /// -------
//               
//        //Adverb + Adjetive = Adjective?
//        
//        //verb + Adjerive
//        
//        //Adjective + Adjective = Should we xreate 2 entities?
//        
//        //Verb + pronoun = Verb?
//        
//        //Verb+Noun=Not clear
//    }
//    
//    /// Coninience method to update status object in the Main Actor
//    private func updateprogress(current:Double? = nil, subtitle:String?){
//        Task { @MainActor in
//            if let current {
//                self.progressStatus.current = current
//            }
//            if let subtitle{
//                self.progressStatus.subtitle = subtitle
//            }
//        }
//  
//    }
//    
//    /// returns a list of entities which will be used to process the rles.
//    private func getEntitiesToApplyRule<T>(for managedObjectType:T.Type, in moc:ModelContext, withPredicate:NSPredicate = NSPredicate(value: true) )->[T]? where T:NSManagedObject{
//        
//        guard let entityName = T.entity().name else {
//            print("no entity name")
//            return nil
//        }
//        let request = NSFetchRequest<T>(entityName: entityName)
//        request.predicate = withPredicate
//        
//        //check for values.... unnecesary??
//        guard let entities = try? moc.fetch(request) else {
//            print ("No match")
//            return nil
//        }
//        
//        guard !entities.isEmpty else {
//            print("No entities")
//            return nil
//        }
//        return entities
//    }
//    
//    /// used for testing purposes.
//    private func testing(in moc:ModelContext){
//        print("function called")
//        
//        let fr = NSFetchRequest<NSDictionary>(entityName: "Theme")
//        fr.propertiesToFetch = ["nameFuzzy"]
//        fr.resultType = .dictionaryResultType
//        fr.fetchLimit = 20
//        
//        guard let results = try? moc.fetch(fr) as? [[String:String]] else {
//            print("testing")
//            return
//        }
//        
//        var distanceArray = [DistanceData]()
//        results.map{$0["nameFuzzy"]}.combinations(ofCount: 2).forEach{ item in
//            if let stringA = item[0], let stringB = item[1] {
//                let d1 = stringA.distanceJaroWinkler(between: stringB)
//                let d2 = stringA.distanceDamerauLevenshtein(between: stringB)
//                let d3 = stringA.hammingDistance(to: stringB)
//                distanceArray.append(DistanceData(a: stringA, b: stringB, jwDistance: d1, dlDistance: d2, hamming: d3))
//                //print(">>: \(stringA)-->\(stringB): \(d1)#\(d2)#\(d3)")
//            }
//        }
//        
//        //Sort array to
//        distanceArray.sort(by: { a, b in
//            a.jwDistance > b.jwDistance
//        })
//        distanceArray.forEach{print($0)}
//        print("ss")
//    
//    }
//}
//
//struct DistanceData:CustomStringConvertible{
//    let a:String
//    let b:String
//    
//    let jwDistance:Double
//    let dlDistance:Int
//    let hamming:Int?
//    
//    var description: String{
//        "\(a)-->\(b): \(jwDistance)#\(dlDistance)#\(String(describing: hamming))"
//    }
//    
//}
