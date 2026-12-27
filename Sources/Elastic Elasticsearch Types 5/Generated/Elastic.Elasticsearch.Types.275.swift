public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsIpRangeBucket: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var key: String?
        public var from: String?
        public var to: String?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(docCount: Int64, key: String? = nil, from: String? = nil, to: String? = nil, additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]) {
            self.docCount = docCount
            self.key = key
            self.from = from
            self.to = to
            self.additional = additional
        }
    }
}
