public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsDateHistogramAggregation: Hashable, Sendable, JSON.Coded {
        public var calendarInterval: String?
        public var extendedBounds: Elastic.Elasticsearch.AggregationsExtendedBoundsFieldDateMath?
        public var hardBounds: Elastic.Elasticsearch.AggregationsExtendedBoundsFieldDateMath?
        public var field: String?
        public var fixedInterval: Elastic.Elasticsearch.Duration?
        public var format: String?
        public var interval: Elastic.Elasticsearch.Duration?
        public var minDocCount: Int64?
        public var missing: Elastic.Elasticsearch.DateTime?
        public var offset: Elastic.Elasticsearch.Duration?
        public var order: Elastic.Elasticsearch.AggregationsAggregateOrder?
        public var params: [String: JSON]?
        public var script: Elastic.Elasticsearch.Script?
        public var timeZone: String?
        public var keyed: Bool?

        public init(
            calendarInterval: String? = nil,
            extendedBounds: Elastic.Elasticsearch.AggregationsExtendedBoundsFieldDateMath? = nil,
            hardBounds: Elastic.Elasticsearch.AggregationsExtendedBoundsFieldDateMath? = nil,
            field: String? = nil,
            fixedInterval: Elastic.Elasticsearch.Duration? = nil,
            format: String? = nil,
            interval: Elastic.Elasticsearch.Duration? = nil,
            minDocCount: Int64? = nil,
            missing: Elastic.Elasticsearch.DateTime? = nil,
            offset: Elastic.Elasticsearch.Duration? = nil,
            order: Elastic.Elasticsearch.AggregationsAggregateOrder? = nil,
            params: [String: JSON]? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            timeZone: String? = nil,
            keyed: Bool? = nil
        ) {
            self.calendarInterval = calendarInterval
            self.extendedBounds = extendedBounds
            self.hardBounds = hardBounds
            self.field = field
            self.fixedInterval = fixedInterval
            self.format = format
            self.interval = interval
            self.minDocCount = minDocCount
            self.missing = missing
            self.offset = offset
            self.order = order
            self.params = params
            self.script = script
            self.timeZone = timeZone
            self.keyed = keyed
        }
    }
}
