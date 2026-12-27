public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetRollupIndexCapsRollupJobSummaryField: Hashable, Sendable, JSON.Coded {
        public var agg: String
        public var timeZone: String?
        public var calendarInterval: Elastic.Elasticsearch.Duration?

        public init(agg: String, timeZone: String? = nil, calendarInterval: Elastic.Elasticsearch.Duration? = nil) {
            self.agg = agg
            self.timeZone = timeZone
            self.calendarInterval = calendarInterval
        }
    }
}
