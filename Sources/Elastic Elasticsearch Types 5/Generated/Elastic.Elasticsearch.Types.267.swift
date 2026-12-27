public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsDoubleTermsBucket: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var key: Double
        public var docCountErrorUpperBound: Int64?
        public var keyAsString: String?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(docCount: Int64, key: Double, docCountErrorUpperBound: Int64? = nil, keyAsString: String? = nil, additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]) {
            self.docCount = docCount
            self.key = key
            self.docCountErrorUpperBound = docCountErrorUpperBound
            self.keyAsString = keyAsString
            self.additional = additional
        }
    }
}
