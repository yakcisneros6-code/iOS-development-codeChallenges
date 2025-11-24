//  🏔️ MTECH Code Challenge TP02: "Compare Arrays"
//  Concept: Practice manipulating arrays; learn basic built-in Swift methods that you'll use every day

//  Instructions:
    // Write a function that takes in two arrays of Strings.
    //  This function should keep track of which elements in either array do not also appear in the other array.
    //  Return a new array of those unique elements

//  Examples:
    //  Input: 
        //  array1: ["Monday", "Tuesday", "Wednesday"], array2: ["Wednesday", "Friday", "Saturday"]
    //  Output:
        //  ["Monday", "Tuesday", "Friday", "Saturday"]

//  ⌺ Black Diamond Challenge:
    //  In another function, return only the items that occur in both arrays.
    //  In another function, use sets to accomplish the same goal.

import Foundation

func CompareArray(from array1: [String], and array2: [String]) -> [String] {
    let set1 = Set(array1)
    let set2 = Set(array2)
    let unique = set1.symmetricDifference(set2)
    return Array(unique)
}

let result = CompareArray(from: ["Monday", "Tuesday", "Wednesday"], and: ["Wednesday", "Friday", "Saturday"])
print(result)
