import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStats: Hashable, Sendable, JSON.Coded {
        public var current: Int64
        public var existsTimeInMillis: Int64
        public var existsTotal: Int64
        public var missingTimeInMillis: Int64
        public var missingTotal: Int64
        public var timeInMillis: Int64
        public var total: Int64
        public var existsTime: Elastic.Elasticsearch.Duration?
        public var missingTime: Elastic.Elasticsearch.Duration?
        @Named("getTime")
        public var getTime: Elastic.Elasticsearch.Duration?

        public init(
            current: Int64,
            existsTimeInMillis: Int64,
            existsTotal: Int64,
            missingTimeInMillis: Int64,
            missingTotal: Int64,
            timeInMillis: Int64,
            total: Int64,
            existsTime: Elastic.Elasticsearch.Duration? = nil,
            missingTime: Elastic.Elasticsearch.Duration? = nil,
            getTime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.current = current
            self.existsTimeInMillis = existsTimeInMillis
            self.existsTotal = existsTotal
            self.missingTimeInMillis = missingTimeInMillis
            self.missingTotal = missingTotal
            self.timeInMillis = timeInMillis
            self.total = total
            self.existsTime = existsTime
            self.missingTime = missingTime
            self.getTime = getTime
        }
    }
}
