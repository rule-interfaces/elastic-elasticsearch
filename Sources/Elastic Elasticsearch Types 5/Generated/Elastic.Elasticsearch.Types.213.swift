public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsWeightedAverageValue: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Double?
        public var script: Elastic.Elasticsearch.Script?

        public init(field: String? = nil, missing: Double? = nil, script: Elastic.Elasticsearch.Script? = nil) {
            self.field = field
            self.missing = missing
            self.script = script
        }
    }
}
