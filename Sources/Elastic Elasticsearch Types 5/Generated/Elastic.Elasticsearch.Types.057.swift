public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsRangeAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Int64?
        public var ranges: [Elastic.Elasticsearch.AggregationsAggregationRange]?
        public var script: Elastic.Elasticsearch.Script?
        public var keyed: Bool?
        public var format: String?

        public init(
            field: String? = nil,
            missing: Int64? = nil,
            ranges: [Elastic.Elasticsearch.AggregationsAggregationRange]? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            keyed: Bool? = nil,
            format: String? = nil
        ) {
            self.field = field
            self.missing = missing
            self.ranges = ranges
            self.script = script
            self.keyed = keyed
            self.format = format
        }
    }
}
