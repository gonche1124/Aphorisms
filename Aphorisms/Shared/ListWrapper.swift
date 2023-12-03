//
//  ListWrapper.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 10/30/23.
//

import Foundation

/// Format a list  with a given number of elements and the rest is get labeled as " & more".
public struct WrappedList2<C>:FormatStyle where C: Collection
{

    public typealias FormatInput =  C
    public typealias FormatOutput = String

    //Standard: (and), short(&),, narrow(none)

    let maxItems:Int

    public func format(_ value: C) -> String {
        var outString = ""
        let totItems = value.count
        for (index, item) in value.enumerated(){
            if index >= maxItems {
                outString += " and \(totItems - index) more"
                break
            }
            outString += ", \(item)"
        }
        let out = outString.dropFirst()
        return String(out)
    }
    
    /// Public initializer so the static functions work...
    public init(maxItems:Int = Int.max){
        self.maxItems = maxItems
    }
}

@available(macOS 12.0, *)
extension FormatStyle where Self == WrappedList2<[String]>{
    public static func listWrapped2(_ maxItems:Int = Int.max)-> WrappedList2<[String]>{
        return WrappedList2(maxItems: maxItems)
    }
}
