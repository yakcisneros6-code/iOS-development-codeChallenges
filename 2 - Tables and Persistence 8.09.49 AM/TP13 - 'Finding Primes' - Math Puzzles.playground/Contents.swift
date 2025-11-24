//  🏔️ MTECH Code Challenge TP13: "Finding Primes"
//  Concept: Solve common math problems in Swift

//  Instructions:
    //  Create a function that checks to see if a given Int is a prime number. Return true if it is. Return false if it is not.

//  Examples:
    //  Input: 7
    //  Output: True

    //  Input: 12
    //  Output: False

//  ⌺ Black Diamond Challenge:
    //  Create a function that generates a list of prime numbers up to a given Int.
    //  The function should return an array of Ints containing all the prime numbers up to and including the given number.

import Foundation

func isPrime(_ number: Int) -> Bool {
    // Numbers less than 2 are NOT prime
    if number < 2 {
        return false
    }
    
    // Check all numbers from 2 up to (but not including) the number itself
    for i in 2..<number {
        //  If the number divides evenly by any of these, it's NOT prime
        if number % i == 0 {
            return false
        }
    }
    
    // If it passes all checks, it's prime
    return true
}


print(isPrime(7))
print(isPrime(12))
