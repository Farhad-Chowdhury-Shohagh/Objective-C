#import <Foundation/Foundation.h>

@interface BankAccount : NSObject
@property (nonatomic, strong) NSString *accountHolder;
@property (nonatomic) int accountNumber;
@property (nonatomic) double balance;
- (instancetype)initWithHolder:(NSString *)holder accountNumber:(int)number balance:(double)balance;
- (void)deposit:(double)amount;
- (void)withdraw:(double)amount;
- (void)showDetails;
@end

@implementation BankAccount
- (instancetype)initWithHolder:(NSString *)holder accountNumber:(int)number balance:(double)balance {
    self = [super init];
    if (self) { _accountHolder = holder; _accountNumber = number; _balance = balance; }
    return self;
}
- (void)deposit:(double)amount { if (amount > 0) _balance += amount; }
- (void)withdraw:(double)amount {
    if (amount <= 0) NSLog(@"Invalid amount.");
    else if (amount > _balance) NSLog(@"Insufficient balance.");
    else _balance -= amount;
}
- (void)showDetails {
    NSLog(@"Account No: %d | Holder: %@ | Balance: %.2f", _accountNumber, _accountHolder, _balance);
}
@end

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        BankAccount *account = [[BankAccount alloc] initWithHolder:@"Farhad" accountNumber:1001 balance:5000.00];
        [account showDetails];
        [account deposit:1500.00];
        [account withdraw:700.00];
        [account showDetails];
    }
    return 0;
}
