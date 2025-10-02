# 🪨✂️📄 A Simple Rock Paper Scissors Game in Jac

This is a simple interactive Rock-Paper-Scissors game implemented in Jac language. Players can compete against the computer in the terminal/CLI.

## Features

Interactive CLI gameplay.

Random computer moves.

Immediate result: Win, Lose, or Tie.

Continuous play — after each round, a new round starts automatically.

Uses Jac constructs: walker, node, can <ability> with <node> entry, [root --> (?node)], [-->].

### Game Structure

Walker:
RPSGame handles the game logic and stores the player's choice.

Node:
round generates the computer's random choice each turn.

Abilities:

start: Initializes the first round.

play: Handles player input, evaluates results, and spawns the next round.

Entry Point:
with entry:__main__ spawns the game walker to start the CLI session.

## Requirements

Jac Language installed and working.

Python 3.10+ (for Jac runtime support).

Terminal/CLI access to run Jac scripts.

No external libraries are required for this basic version.

## How to Run
Clone the repo to your machine: git clone https://github.com/Allan-developer-web/jac-lang-assignment1.git
#### Open a terminal and navigate to the folder containing rock_paper_scissors.jac.

cd path/to/your/game


#### Run the Jac script:

jac run rock_paper_scissors.jac


#### The game will prompt you:

Choose rock, paper, or scissors:


Type your choice (rock, paper, or scissors) and press Enter.

The game will display the computer's choice and the result:

"It's a tie!"

"You win!"

"You lose!"

The game will automatically start the next round. To stop, close the terminal or press Ctrl+C.

##### Example Gameplay
Choose rock, paper, or scissors: rock
Computer chose scissors
You win!

Choose rock, paper, or scissors: paper
Computer chose rock
You win!

Choose rock, paper, or scissors: scissors
Computer chose scissors
It's a tie!

## Customization

Change the computer's behavior: Modify the computer_choice logic in the round node.

Add score tracking: Store wins/losses in the RPSGame walker using a list or counters.

Enhance with AI hints: Later, you can integrate byLLM to provide dynamic commentary or taunts.

## Notes

This is a minimal Jac game for learning purposes.

The game runs entirely in CLI, no GUI required.

The design uses Jac’s walker/node/abilities pattern, making it easy to expand.


# Here’s a step-by-step explanation of how to run your AI-Enhanced Rock-Paper-Scissors game in Jac/byLLM.jac:

## 1️⃣ Prerequisites

Before running the game, ensure:

Jac is installed and your environment can run Jac scripts.

Python 3.10+ (or the version compatible with Jac runtime) is installed.

LiteLLM / byLLM is installed via pip:

pip install byllm


### Valid Gemini API key for AI hints:

Generate your key from Google Generative AI API
.

Set the API key in your environment:

Windows PowerShell:

setx GEMINI_API_KEY "YOUR_API_KEY_HERE"


Linux/macOS:

export GEMINI_API_KEY="YOUR_API_KEY_HERE"


Replace "YOUR_API_KEY_HERE" with your actual API key. Restart the terminal after setting it.

## 2️⃣ Save the Jac Script

Save your script as a file, e.g.:

byLLM.jac

## 3️⃣ Run the Game in Terminal / CLI

Navigate to the folder containing your .jac file:

cd path/to/your/script


Run the game using Jac:

jac run rock_paper_scissors_ai.jac

## 4️⃣ How the Game Works

The game initializes the RPSGame walker.

The round node generates a random computer choice: rock, paper, or scissors.

The player is prompted:

Choose rock, paper, or scissors:


Player types their choice and presses Enter.

The computer's choice is displayed:

Computer chose scissors


The AI provides a fun hint or taunt using give_hint() (powered by Gemini).

The game evaluates the result:

"It's a tie!"

"You win!"

"You lose!"

A new round is automatically spawned for continuous play.

Stop the game by pressing Ctrl+C in the terminal.

## 5️⃣ Notes & Tips

API Key Required: Without a valid API key, give_hint() will fail. If you don’t want AI hints, you can replace give_hint() with a static message.

Example:

def give_hint(player_choice: str, computer_choice: str) -> str {
    return "Think carefully for your next move!"
}


Modify Gameplay:

Change computer behavior in the round node.

Add score tracking inside the RPSGame walker.

Customize AI hints for more personality or dynamic commentary.
