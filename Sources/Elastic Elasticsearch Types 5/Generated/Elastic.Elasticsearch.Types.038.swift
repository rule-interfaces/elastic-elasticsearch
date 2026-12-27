public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCardinalityAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var precisionThreshold: Int64?
        public var rehash: Bool?
        public var executionHint: Elastic.Elasticsearch.AggregationsCardinalityAggregation.ExecutionHint?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            precisionThreshold: Int64? = nil,
            rehash: Bool? = nil,
            executionHint: Elastic.Elasticsearch.AggregationsCardinalityAggregation.ExecutionHint? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.precisionThreshold = precisionThreshold
            self.rehash = rehash
            self.executionHint = executionHint
        }
    }
}

extension Elastic.Elasticsearch.AggregationsCardinalityAggregation.ExecutionHint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global_ordinals": .globalOrdinals
            case "segment_ordinals": .segmentOrdinals
            case "direct": .direct
            case "save_memory_heuristic": .saveMemoryHeuristic
            case "save_time_heuristic": .saveTimeHeuristic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .globalOrdinals: "global_ordinals"
        case .segmentOrdinals: "segment_ordinals"
        case .direct: "direct"
        case .saveMemoryHeuristic: "save_memory_heuristic"
        case .saveTimeHeuristic: "save_time_heuristic"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsCardinalityAggregation {
    public enum ExecutionHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case globalOrdinals
        case segmentOrdinals
        case direct
        case saveMemoryHeuristic
        case saveTimeHeuristic
        case other(String)
    }
}
