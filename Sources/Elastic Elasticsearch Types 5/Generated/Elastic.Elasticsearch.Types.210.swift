public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsMultiTermLookup: Hashable, Sendable, JSON.Coded {
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var field: String?
        public var script: Elastic.Elasticsearch.Script?

        public init(missing: Elastic.Elasticsearch.AggregationsMissing? = nil, field: String? = nil, script: Elastic.Elasticsearch.Script? = nil) {
            self.missing = missing
            self.field = field
            self.script = script
        }
    }
}
