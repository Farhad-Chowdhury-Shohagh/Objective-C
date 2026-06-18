#import <Foundation/Foundation.h>

@interface Weather : NSObject
@property (nonatomic, strong) NSString *city;
@property (nonatomic) double temperature;
@property (nonatomic, strong) NSString *condition;
- (instancetype)initWithCity:(NSString *)city temperature:(double)temperature condition:(NSString *)condition;
- (void)display;
@end

@implementation Weather
- (instancetype)initWithCity:(NSString *)city temperature:(double)temperature condition:(NSString *)condition {
    self = [super init];
    if (self) { _city = city; _temperature = temperature; _condition = condition; }
    return self;
}
- (void)display {
    NSLog(@"City: %@ | Temperature: %.2f°C | Condition: %@", _city, _temperature, _condition);
}
@end

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        // Demo version: no internet/API required. You can replace this with real API code later.
        Weather *weather = [[Weather alloc] initWithCity:@"Dhaka" temperature:31.50 condition:@"Sunny"];
        NSLog(@"--- Weather Console Demo ---");
        [weather display];
    }
    return 0;
}
