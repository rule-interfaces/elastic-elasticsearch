public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsAdjacencyMatrixAggregation: Hashable, Sendable, JSON.Coded {
        public var filters: [String: Elastic.Elasticsearch.QueryDslQueryContainer]?
        public var separator: String?

        public init(filters: [String: Elastic.Elasticsearch.QueryDslQueryContainer]? = nil, separator: String? = nil) {
            self.filters = filters
            self.separator = separator
        }
    }
}
