#import <Foundation/Foundation.h>

@interface Student : NSObject
@property (nonatomic, strong) NSString *name;
@property (nonatomic) int studentID;
@property (nonatomic) float marks;
- (instancetype)initWithName:(NSString *)name studentID:(int)studentID marks:(float)marks;
- (NSString *)grade;
- (void)display;
@end

@implementation Student
- (instancetype)initWithName:(NSString *)name studentID:(int)studentID marks:(float)marks {
    self = [super init];
    if (self) { _name = name; _studentID = studentID; _marks = marks; }
    return self;
}
- (NSString *)grade {
    if (_marks >= 80) return @"A+";
    else if (_marks >= 70) return @"A";
    else if (_marks >= 60) return @"A-";
    else if (_marks >= 50) return @"B";
    else return @"Fail";
}
- (void)display {
    NSLog(@"ID: %d | Name: %@ | Marks: %.2f | Grade: %@", _studentID, _name, _marks, [self grade]);
}
@end

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSMutableArray *students = [NSMutableArray array];
        [students addObject:[[Student alloc] initWithName:@"Farhad" studentID:101 marks:85.50]];
        [students addObject:[[Student alloc] initWithName:@"Nadir" studentID:102 marks:76.25]];
        [students addObject:[[Student alloc] initWithName:@"Tareq" studentID:103 marks:91.00]];
        NSLog(@"--- Student Management System ---");
        for (Student *student in students) [student display];
    }
    return 0;
}
