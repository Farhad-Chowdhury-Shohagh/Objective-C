#import <Foundation/Foundation.h>

@interface Book : NSObject
@property (nonatomic, strong) NSString *title;
@property (nonatomic, strong) NSString *author;
@property (nonatomic) BOOL issued;
- (instancetype)initWithTitle:(NSString *)title author:(NSString *)author;
- (void)display;
@end

@implementation Book
- (instancetype)initWithTitle:(NSString *)title author:(NSString *)author {
    self = [super init];
    if (self) { _title = title; _author = author; _issued = NO; }
    return self;
}
- (void)display {
    NSLog(@"Title: %@ | Author: %@ | Status: %@", _title, _author, _issued ? @"Issued" : @"Available");
}
@end

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSMutableArray *books = [NSMutableArray array];
        [books addObject:[[Book alloc] initWithTitle:@"Objective-C Basics" author:@"Apple Developer"]];
        [books addObject:[[Book alloc] initWithTitle:@"Programming Concepts" author:@"John Smith"]];
        ((Book *)books[0]).issued = YES;
        NSLog(@"--- Library Management System ---");
        for (Book *book in books) [book display];
    }
    return 0;
}
