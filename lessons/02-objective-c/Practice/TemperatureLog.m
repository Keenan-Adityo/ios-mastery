#import "TemperatureLog.h"

NSErrorDomain const LMTemperatureErrorDomain = @"TemperatureLog";

@interface LMTemperatureLog ()
@property (nonatomic, strong) NSMutableArray<NSNumber *> *storage;
@end

@implementation LMTemperatureLog

- (instancetype)init {
    self = [super init];
    if (self) {
        _storage = [NSMutableArray array];
    }
    return self;
}

- (nullable instancetype)initWithCSV:(NSString *)csv error:(NSError **)error {
    self = [self init];
    // TODO: split the string and add each number.
    // On a bad part, fill in *error (if error is not NULL) and return nil.
    // Hint: NSScanner has scanDouble: and atEnd.
    return self;
}

- (NSArray<NSNumber *> *)readings {
    // TODO: return an immutable copy of storage
    return @[];
}

- (nullable NSNumber *)average {
    // TODO
    return nil;
}

- (void)addReading:(double)celsius {
    // TODO: box the double as an NSNumber
}

- (NSArray<NSNumber *> *)readingsAbove:(double)limit {
    // TODO
    return @[];
}

@end
