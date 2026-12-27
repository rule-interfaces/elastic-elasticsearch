public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupDateHistogramGrouping: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var delay: Elastic.Elasticsearch.Duration?
        public var format: String?
        public var interval: Elastic.Elasticsearch.Duration?
        public var calendarInterval: Elastic.Elasticsearch.Duration?
        public var fixedInterval: Elastic.Elasticsearch.Duration?
        public var timeZone: String?

        public init(
            field: String,
            delay: Elastic.Elasticsearch.Duration? = nil,
            format: String? = nil,
            interval: Elastic.Elasticsearch.Duration? = nil,
            calendarInterval: Elastic.Elasticsearch.Duration? = nil,
            fixedInterval: Elastic.Elasticsearch.Duration? = nil,
            timeZone: String? = nil
        ) {
            self.field = field
            self.delay = delay
            self.format = format
            self.interval = interval
            self.calendarInterval = calendarInterval
            self.fixedInterval = fixedInterval
            self.timeZone = timeZone
        }
    }
}
