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
    if (!self) { return nil; }
    for (NSString *part in [csv componentsSeparatedByString:@","]) {
        NSScanner *scanner = [NSScanner scannerWithString:part];
        double value = 0;
        // atEnd rejects input such as "20abc", where only the start is a number.
        if (![scanner scanDouble:&value] || !scanner.atEnd) {
            if (error) {
                NSString *message = [NSString stringWithFormat:@"'%@' is not a number", part];
                *error = [NSError errorWithDomain:LMTemperatureErrorDomain
                                             code:1
                                         userInfo:@{NSLocalizedDescriptionKey: message}];
            }
            return nil;
        }
        [self addReading:value];
    }
    return self;
}

- (NSArray<NSNumber *> *)readings {
    return [self.storage copy];
}

- (nullable NSNumber *)average {
    if (self.storage.count == 0) { return nil; }
    double sum = 0;
    for (NSNumber *reading in self.storage) { sum += reading.doubleValue; }
    return @(sum / self.storage.count);
}

- (void)addReading:(double)celsius {
    [self.storage addObject:@(celsius)];
}

- (NSArray<NSNumber *> *)readingsAbove:(double)limit {
    NSMutableArray<NSNumber *> *result = [NSMutableArray array];
    for (NSNumber *reading in self.storage) {
        if (reading.doubleValue > limit) { [result addObject:reading]; }
    }
    return result;
}

@end
