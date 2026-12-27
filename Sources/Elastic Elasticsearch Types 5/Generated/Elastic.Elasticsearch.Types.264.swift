public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsVariableWidthHistogramBucket: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var min: Double
        public var key: Double
        public var max: Double
        public var minAsString: String?
        public var keyAsString: String?
        public var maxAsString: String?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(
            docCount: Int64,
            min: Double,
            key: Double,
            max: Double,
            minAsString: String? = nil,
            keyAsString: String? = nil,
            maxAsString: String? = nil,
            additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]
        ) {
            self.docCount = docCount
            self.min = min
            self.key = key
            self.max = max
            self.minAsString = minAsString
            self.keyAsString = keyAsString
            self.maxAsString = maxAsString
            self.additional = additional
        }
    }
}
