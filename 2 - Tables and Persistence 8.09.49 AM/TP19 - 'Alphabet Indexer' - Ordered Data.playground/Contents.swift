//  🏔️ MTECH Code Challenge TP19: "Alphabet Indexer"
//  Concept: Practice storing and evaluating a custom dataset

//  Instructions:
    //  When provided with a letter, return its position in the English alphabet.
    //  Your code should either throw an error, return nil, or fail to compile if something other than a single letter is provided.

//  Examples:
    //  Input: "a"
    //  Output: 1

//  Notes:
    //  Your code should be case insensitive.

//  ⌺ Black Diamond Challenge:
    //  Extend the functionality to handle strings with multiple characters. For such strings, return the sum of the positions of all the letters in the string. If any non-letter characters are present, throw an error, return nil, or fail to compile.
    //  Rewrite your function to not rely on using a literal array for the alphabet. (In other words, the alphabet itself should not appear in your function.)
import SwiftUI

enum AlphabetIndexer: Int, CaseIterable {
    case a = 1, b, c, d, e, f, g, h, i, j, k, l, m,
         n, o, p, q, r, s, t, u, v, w, x, y, z

    static func position(of letter: String) -> Int? {
        // Make sure it’s only one character
        guard letter.count == 1 else { return nil }

        // Lowercase so it works for uppercase input too
        let lower = letter.lowercased()

        // Loop through all enum cases
        for item in AlphabetIndexer.allCases {
            if "\(item)" == lower {   // turn case into a string and compare
                return item.rawValue  // return its number
            }
        }

        // Not found (not a letter)
        return nil
    }
}

// Examples
print(AlphabetIndexer.position(of: "a")!) // 1
print(AlphabetIndexer.position(of: "Z")!) // 26
print(AlphabetIndexer.position(of: "1") as Any)  // nil
print(AlphabetIndexer.position(of: "ab") as Any) // nil

