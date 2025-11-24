//  🏔️ MTECH Code Challenge TP15: "Removing Spaces"
//  Concept: Practice modifying strings

//  Instructions:
    //  Create a function that accepts a string as input and returns a different string.
    //  Remove the spaces from the input string, then return the resultant string.

//  Examples:
    //  Input: "Hello, world!"
    //  Output: "Hello,world!"

//  ⌺ Black Diamond Challenge:
    //  Make it so that spaces are not removed if they come after a period, exclamation point, or question mark.
    //  Create another function that can accept as input any string that has previously been returned and give you the original input string.

// Function to remove spaces from a string
func removeSpacesFromText(_ text: String) -> String {
    // Step 1: Store the input text in a variable (optional, just for clarity)
    let originalText = text
    
    // Step 2: Replace all spaces " " with an empty string ""
    let textWithoutSpaces = originalText.replacingOccurrences(of: " ", with: "")
    
    // Step 3: Return the new string that has no spaces
    return textWithoutSpaces
}

// Example usage:
let result = removeSpacesFromText("Hello, world!")
print(result)  // Output: Hello,world!
