public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCompositeAggregation: Hashable, Sendable, JSON.Coded {
        public var after: [String: Elastic.Elasticsearch.FieldValue]?
        public var size: Int64?
        public var sources: [[String: Elastic.Elasticsearch.AggregationsCompositeAggregationSource]]?

        public init(after: [String: Elastic.Elasticsearch.FieldValue]? = nil, size: Int64? = nil, sources: [[String: Elastic.Elasticsearch.AggregationsCompositeAggregationSource]]? = nil) {
            self.after = after
            self.size = size
            self.sources = sources
        }
    }
}
