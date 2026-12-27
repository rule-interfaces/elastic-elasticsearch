public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldCapsFieldCapability: Hashable, Sendable, JSON.Coded {
        public var aggregatable: Bool
        public var searchable: Bool
        public var type: String
        public var indices: Elastic.Elasticsearch.Indices?
        public var meta: [String: JSON]?
        public var nonAggregatableIndices: Elastic.Elasticsearch.Indices?
        public var nonSearchableIndices: Elastic.Elasticsearch.Indices?
        public var inference: Bool?
        public var nonInferenceIndices: Elastic.Elasticsearch.Indices?
        public var passthrough: Bool?
        public var nonPassthroughIndices: Elastic.Elasticsearch.Indices?
        public var metadataField: Bool?
        public var timeSeriesDimension: Bool?
        public var timeSeriesMetric: Elastic.Elasticsearch.FieldCapsFieldCapability.TimeSeriesMetric?
        public var nonDimensionIndices: [String]?
        public var metricConflictsIndices: [String]?

        public init(
            aggregatable: Bool,
            searchable: Bool,
            type: String,
            indices: Elastic.Elasticsearch.Indices? = nil,
            meta: [String: JSON]? = nil,
            nonAggregatableIndices: Elastic.Elasticsearch.Indices? = nil,
            nonSearchableIndices: Elastic.Elasticsearch.Indices? = nil,
            inference: Bool? = nil,
            nonInferenceIndices: Elastic.Elasticsearch.Indices? = nil,
            passthrough: Bool? = nil,
            nonPassthroughIndices: Elastic.Elasticsearch.Indices? = nil,
            metadataField: Bool? = nil,
            timeSeriesDimension: Bool? = nil,
            timeSeriesMetric: Elastic.Elasticsearch.FieldCapsFieldCapability.TimeSeriesMetric? = nil,
            nonDimensionIndices: [String]? = nil,
            metricConflictsIndices: [String]? = nil
        ) {
            self.aggregatable = aggregatable
            self.searchable = searchable
            self.type = type
            self.indices = indices
            self.meta = meta
            self.nonAggregatableIndices = nonAggregatableIndices
            self.nonSearchableIndices = nonSearchableIndices
            self.inference = inference
            self.nonInferenceIndices = nonInferenceIndices
            self.passthrough = passthrough
            self.nonPassthroughIndices = nonPassthroughIndices
            self.metadataField = metadataField
            self.timeSeriesDimension = timeSeriesDimension
            self.timeSeriesMetric = timeSeriesMetric
            self.nonDimensionIndices = nonDimensionIndices
            self.metricConflictsIndices = metricConflictsIndices
        }
    }
}

extension Elastic.Elasticsearch.FieldCapsFieldCapability.TimeSeriesMetric {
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

extension Elastic.Elasticsearch.FieldCapsFieldCapability {
    public enum TimeSeriesMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gauge
        case counter
        case summary
        case histogram
        case position
        case other(String)
    }
}
