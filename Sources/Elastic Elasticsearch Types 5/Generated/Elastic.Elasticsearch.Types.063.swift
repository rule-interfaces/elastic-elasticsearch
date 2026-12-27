public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsStringStatsAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var showDistribution: Bool?

        public init(field: String? = nil, missing: Elastic.Elasticsearch.AggregationsMissing? = nil, script: Elastic.Elasticsearch.Script? = nil, showDistribution: Bool? = nil) {
            self.field = field
            self.missing = missing
            self.script = script
            self.showDistribution = showDistribution
        }
    }
}
