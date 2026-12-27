public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsUnmappedSamplerAggregate: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var meta: [String: JSON]?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(docCount: Int64, meta: [String: JSON]? = nil, additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]) {
            self.docCount = docCount
            self.meta = meta
            self.additional = additional
        }
    }
}
