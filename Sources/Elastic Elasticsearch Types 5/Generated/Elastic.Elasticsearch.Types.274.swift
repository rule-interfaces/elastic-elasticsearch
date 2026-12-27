public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsRangeBucket: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var from: Double?
        public var to: Double?
        public var fromAsString: String?
        public var toAsString: String?
        public var key: String?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(
            docCount: Int64,
            from: Double? = nil,
            to: Double? = nil,
            fromAsString: String? = nil,
            toAsString: String? = nil,
            key: String? = nil,
            additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]
        ) {
            self.docCount = docCount
            self.from = from
            self.to = to
            self.fromAsString = fromAsString
            self.toAsString = toAsString
            self.key = key
            self.additional = additional
        }
    }
}
