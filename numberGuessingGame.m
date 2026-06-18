#import <Foundation/Foundation.h>

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        int secretNumber = arc4random_uniform(100) + 1;
        int guess;
        int attempts = 7;
        NSLog(@"Guess a number between 1 and 100. You have %d chances.", attempts);
        for (int i = 1; i <= attempts; i++) {
            NSLog(@"Attempt %d:", i);
            scanf("%d", &guess);
            if (guess == secretNumber) {
                NSLog(@"Congratulations! You guessed correctly.");
                return 0;
            } else if (guess > secretNumber) NSLog(@"Too high!");
            else NSLog(@"Too low!");
        }
        NSLog(@"Game Over! The number was %d", secretNumber);
    }
    return 0;
}
