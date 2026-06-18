#import <Foundation/Foundation.h>

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        double a, b;
        char op;
        NSLog(@"Enter first number:");
        scanf("%lf", &a);
        NSLog(@"Enter operator (+, -, *, /):");
        scanf(" %c", &op);
        NSLog(@"Enter second number:");
        scanf("%lf", &b);
        switch (op) {
            case '+': NSLog(@"Result: %.2f", a + b); break;
            case '-': NSLog(@"Result: %.2f", a - b); break;
            case '*': NSLog(@"Result: %.2f", a * b); break;
            case '/':
                if (b == 0) NSLog(@"Error: Division by zero is not allowed.");
                else NSLog(@"Result: %.2f", a / b);
                break;
            default: NSLog(@"Invalid operator.");
        }
    }
    return 0;
}
