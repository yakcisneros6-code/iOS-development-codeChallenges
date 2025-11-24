//  🏔️ MTECH Code Challenge TP27: "In the Ballpark" ⚾️
//  Concept: Evaluate data with custom parameters

//  Instructions:
    //  Create a function called ballparkCompare that accepts 3 integers: a, b, and an optional margin. It should return an integer.
    //  The function should identify whether a is lower than, close to, or higher than b.
    //  We will consider "a" in the ballpark of "b" if the distance between a and b is less than the margin value.
        //  When a is close to b, return 0.
        //  When a is less than b, return -1.
        //  When a is greater than b, return 1.

//  Notes:
    //  If margin is not given or is less than 0, treat it as zero.

//  Examples:
    //  Input: (a: 103, b: 880, margin: 300)
    //  Output: -1

    //  Input: (a: 39, b: 10, margin: 50)
    //  Output: 0

//  ⌺ Black Diamond Challenge:
    //  Enhance the ballparkCompare function to accept two additional optional parameter called "rounding" and "roundValue".
    //  The "rounding" parameter should be an enum with cases for "up", "down", and "nearest".
    //  If "rounding" is provided, the function should round the values of a and b before comparing them, according to the rounding rule specified
    //  Round the numbers to the nearest multiple of the roundValue (i.e., if roundValue is 30, then 77 would round to 90)
    //  Ensure that the function still considers the margin when comparing the rounded values.

import Foundation

func ballParkCompare(a: Double, b: Double, margin: Double = 0) -> Int {
    let effectiveMargin = max(0, margin)
    // Calculate the absolute distance between a and b.
    let distance = abs(a - b)

    // Check if the distance is within the effective margin.
    if distance <= effectiveMargin { // Use <= for correct margin logic
        return 0
    } else if a < b { // Check if a is less than b
        return -1
    } else { // Otherwise, a must be greater than b
        return 1
    }
}

// Example calls:
print(ballParkCompare(a: 10, b: 10.1, margin: 0.2)) // → 0 (close enough)
print(ballParkCompare(a: 5, b: 8)) // → -1 (a is smaller)
print(ballParkCompare(a: 12, b: 8, margin: 1)) // → 1 (a is bigger)
