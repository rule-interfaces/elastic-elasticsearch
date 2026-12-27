public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherHourAndMinute: Hashable, Sendable, JSON.Coded {
        public var hour: [Int64]
        public var minute: [Int64]

        public init(hour: [Int64], minute: [Int64]) {
            self.hour = hour
            self.minute = minute
        }
    }
}
