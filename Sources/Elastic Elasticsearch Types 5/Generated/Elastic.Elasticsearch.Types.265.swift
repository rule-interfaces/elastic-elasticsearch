public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsStringTermsBucket: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var key: Elastic.Elasticsearch.FieldValue
        public var docCountErrorUpperBound: Int64?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(docCount: Int64, key: Elastic.Elasticsearch.FieldValue, docCountErrorUpperBound: Int64? = nil, additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]) {
            self.docCount = docCount
            self.key = key
            self.docCountErrorUpperBound = docCountErrorUpperBound
            self.additional = additional
        }
    }
}
