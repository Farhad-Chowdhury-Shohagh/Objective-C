#import <Foundation/Foundation.h>

@interface Contact : NSObject
@property (nonatomic, strong) NSString *name;
@property (nonatomic, strong) NSString *phone;
- (instancetype)initWithName:(NSString *)name phone:(NSString *)phone;
- (void)display;
@end

@implementation Contact
- (instancetype)initWithName:(NSString *)name phone:(NSString *)phone {
    self = [super init];
    if (self) { _name = name; _phone = phone; }
    return self;
}
- (void)display { NSLog(@"Name: %@ | Phone: %@", _name, _phone); }
@end

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSMutableArray *contacts = [NSMutableArray array];
        [contacts addObject:[[Contact alloc] initWithName:@"Farhad" phone:@"01700000000"]];
        [contacts addObject:[[Contact alloc] initWithName:@"Zidan" phone:@"01800000000"]];
        NSString *searchName = @"Farhad";
        NSLog(@"--- Contact List ---");
        for (Contact *contact in contacts) [contact display];
        NSLog(@"--- Search Result for %@ ---", searchName);
        for (Contact *contact in contacts) {
            if ([contact.name isEqualToString:searchName]) [contact display];
        }
    }
    return 0;
}
