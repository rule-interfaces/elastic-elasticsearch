public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetRollupCapsRollupFieldSummary: Hashable, Sendable, JSON.Coded {
        public var agg: String
        public var calendarInterval: Elastic.Elasticsearch.Duration?
        public var timeZone: String?

        public init(agg: String, calendarInterval: Elastic.Elasticsearch.Duration? = nil, timeZone: String? = nil) {
            self.agg = agg
            self.calendarInterval = calendarInterval
            self.timeZone = timeZone
        }
    }
}
