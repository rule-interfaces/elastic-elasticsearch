public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingAggregateMetricDoubleProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.TypeValue
        public var defaultMetric: String
        public var metrics: [String]
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.SyntheticSourceKeep?
        public var ignoreMalformed: Bool?
        public var timeSeriesMetric: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.TimeSeriesMetric?

        public init(
            defaultMetric: String,
            metrics: [String],
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.SyntheticSourceKeep? = nil,
            ignoreMalformed: Bool? = nil,
            timeSeriesMetric: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.TimeSeriesMetric? = nil
        ) {
            self.defaultMetric = defaultMetric
            self.metrics = metrics
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.ignoreMalformed = ignoreMalformed
            self.timeSeriesMetric = timeSeriesMetric
            self.type = .aggregateMetricDouble
        }

        private init(
            type: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.TypeValue,
            defaultMetric: String,
            metrics: [String],
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.SyntheticSourceKeep?,
            ignoreMalformed: Bool?,
            timeSeriesMetric: Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.TimeSeriesMetric?
        ) {
            self.type = type
            self.defaultMetric = defaultMetric
            self.metrics = metrics
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.ignoreMalformed = ignoreMalformed
            self.timeSeriesMetric = timeSeriesMetric
        }
    }
}

extension Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.Dynamic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "runtime": .runtime
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .runtime: "runtime"
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.SyntheticSourceKeep {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "arrays": .arrays
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .arrays: "arrays"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty.TimeSeriesMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gauge": .gauge
            case "counter": .counter
            case "summary": .summary
            case "histogram": .histogram
            case "position": .position
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gauge: "gauge"
        case .counter: "counter"
        case .summary: "summary"
        case .histogram: "histogram"
        case .position: "position"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregateMetricDouble = "aggregate_metric_double"
    }
}

extension Elastic.Elasticsearch.MappingAggregateMetricDoubleProperty {
    public enum TimeSeriesMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gauge
        case counter
        case summary
        case histogram
        case position
        case other(String)
    }
}
