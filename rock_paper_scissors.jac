"""A Simple Rock Paper Scissors Game in Jac"""


import random;

walker RPSGame {
    has player_choice: str;

    can start with `root entry;
    can play with round entry;
}

node round {
    has computer_choice: str = random.choice(["rock", "paper", "scissors"]);
}

# ----------------------------
# Ability Implementations
# ----------------------------
impl RPSGame.start {
    if not [root --> (`?round)] {
        next = root ++> round(random.choice(["rock", "paper", "scissors"]));
    } else {
        next = [root --> (`?round)];
    }
    visit next;
}

impl RPSGame.play {
    if [-->] {
        visit [-->];
    } else {
        self.player_choice = input("Choose rock, paper, or scissors: ");

        print("Computer chose", here.computer_choice);

        if self.player_choice == here.computer_choice {
            print("It's a tie!");
        }

        if (self.player_choice == "rock" and here.computer_choice == "scissors") or
           (self.player_choice == "paper" and here.computer_choice == "rock") or
           (self.player_choice == "scissors" and here.computer_choice == "paper") {
            print("You win!");
        }

        if (self.player_choice == "rock" and here.computer_choice == "paper") or
           (self.player_choice == "paper" and here.computer_choice == "scissors") or
           (self.player_choice == "scissors" and here.computer_choice == "rock") {
            print("You lose!");
        }

        # Play again
        here ++> round(random.choice(["rock", "paper", "scissors"]));
    }
}

# ----------------------------
# Entry Point
# ----------------------------
with entry:__main__ {
    root spawn RPSGame(1);
}











