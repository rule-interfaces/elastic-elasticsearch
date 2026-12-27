public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesCgroupCpuStat: Hashable, Sendable, JSON.Coded {
        public var numberOfElapsedPeriods: Int64?
        public var numberOfTimesThrottled: Int64?
        public var timeThrottledNanos: Int64?

        public init(numberOfElapsedPeriods: Int64? = nil, numberOfTimesThrottled: Int64? = nil, timeThrottledNanos: Int64? = nil) {
            self.numberOfElapsedPeriods = numberOfElapsedPeriods
            self.numberOfTimesThrottled = numberOfTimesThrottled
            self.timeThrottledNanos = timeThrottledNanos
        }
    }
}
