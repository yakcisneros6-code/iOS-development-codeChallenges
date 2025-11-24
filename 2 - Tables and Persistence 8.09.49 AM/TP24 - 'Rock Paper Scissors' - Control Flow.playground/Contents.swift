//  🏔️ MTECH Code Challenge TP24: "Rock Paper Scissors"
//  Concept: Practice writing functions with game logic

//  Instructions:
    //  Create a function that takes in two strings. The strings will be either "rock", "paper", or "scissors", with one input for each player respectively.
    //  Determine who wins, and return a string saying which player won.

//  Examples:
    //  Input: "scissors", "paper"
    //  Output: "Player 1 won!"

    //  Input: "scissors", "rock"
    //  Output: "Player 2 won!"
    
    //  Input: "paper", "paper"
    //  Output: "Draw!"

//  ⌺ Black Diamond Challenge:
    //  Expand your game to include Spock and Lizard as weapon options. You can view the matchups here: 🔗https://www.samkass.com/theories/RPSSL.html

import Foundation


func rockPaperScissors(_ player1: String, _ player2: String) -> String {
    // If both players choose the same move...
    if player1 == player2 {
        return "Draw!"
    }
    
    // Check  for Player 1
    if (player1 == "rock" && player2 == "scissors") ||
        (player1 == "paper" && player2 == "rock") ||
        (player1 == "scissors" && player2 == "paper") {
        return "Player 1 won!"
    } else {
        return "Player 2 won!"
    } //  Player 2 wins
}
    rockPaperScissors("scissors", "paper") // "Player 1 won!"
    rockPaperScissors("rock", "paper")     // "Player 2 won!"
    rockPaperScissors("rock", "rock")      // "Draw!"
    print(rockPaperScissors("scissors", "paper")) // Player 1 won!
    print(rockPaperScissors("rock", "paper"))     // Player 2 won!
    print(rockPaperScissors("rock", "rock"))      // Draw!

