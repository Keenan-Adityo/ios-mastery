#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

extern NSErrorDomain const LMTemperatureErrorDomain;

NS_SWIFT_NAME(TemperatureLog)
@interface LMTemperatureLog : NSObject

@property (nonatomic, copy, readonly) NSArray<NSNumber *> *readings;

/// The mean of all readings, or nil when there are none.
@property (nonatomic, readonly, nullable) NSNumber *average;

/// Parses comma-separated numbers such as "20.5,21". Fails if any part is not a number.
- (nullable instancetype)initWithCSV:(NSString *)csv error:(NSError **)error;

- (void)addReading:(double)celsius;
- (NSArray<NSNumber *> *)readingsAbove:(double)limit NS_SWIFT_NAME(readings(above:));

@end

NS_ASSUME_NONNULL_END
