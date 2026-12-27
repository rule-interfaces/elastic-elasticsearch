public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsMatrixStatsAggregate: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var meta: [String: JSON]?
        public var fields: [Elastic.Elasticsearch.AggregationsMatrixStatsFields]?

        public init(docCount: Int64, meta: [String: JSON]? = nil, fields: [Elastic.Elasticsearch.AggregationsMatrixStatsFields]? = nil) {
            self.docCount = docCount
            self.meta = meta
            self.fields = fields
        }
    }
}
