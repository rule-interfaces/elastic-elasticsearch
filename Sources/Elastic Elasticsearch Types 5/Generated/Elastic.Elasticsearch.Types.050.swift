public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsHistogramAggregation: Hashable, Sendable, JSON.Coded {
        public var extendedBounds: Elastic.Elasticsearch.AggregationsExtendedBoundsdouble?
        public var hardBounds: Elastic.Elasticsearch.AggregationsExtendedBoundsdouble?
        public var field: String?
        public var interval: Double?
        public var minDocCount: Int64?
        public var missing: Double?
        public var offset: Double?
        public var order: Elastic.Elasticsearch.AggregationsAggregateOrder?
        public var script: Elastic.Elasticsearch.Script?
        public var format: String?
        public var keyed: Bool?

        public init(
            extendedBounds: Elastic.Elasticsearch.AggregationsExtendedBoundsdouble? = nil,
            hardBounds: Elastic.Elasticsearch.AggregationsExtendedBoundsdouble? = nil,
            field: String? = nil,
            interval: Double? = nil,
            minDocCount: Int64? = nil,
            missing: Double? = nil,
            offset: Double? = nil,
            order: Elastic.Elasticsearch.AggregationsAggregateOrder? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            format: String? = nil,
            keyed: Bool? = nil
        ) {
            self.extendedBounds = extendedBounds
            self.hardBounds = hardBounds
            self.field = field
            self.interval = interval
            self.minDocCount = minDocCount
            self.missing = missing
            self.offset = offset
            self.order = order
            self.script = script
            self.format = format
            self.keyed = keyed
        }
    }
}
