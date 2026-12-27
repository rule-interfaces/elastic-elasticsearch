public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsDiversifiedSamplerAggregation: Hashable, Sendable, JSON.Coded {
        public var executionHint: Elastic.Elasticsearch.AggregationsDiversifiedSamplerAggregation.ExecutionHint?
        public var maxDocsPerValue: Int64?
        public var script: Elastic.Elasticsearch.Script?
        public var shardSize: Int64?
        public var field: String?

        public init(
            executionHint: Elastic.Elasticsearch.AggregationsDiversifiedSamplerAggregation.ExecutionHint? = nil,
            maxDocsPerValue: Int64? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            shardSize: Int64? = nil,
            field: String? = nil
        ) {
            self.executionHint = executionHint
            self.maxDocsPerValue = maxDocsPerValue
            self.script = script
            self.shardSize = shardSize
            self.field = field
        }
    }
}

extension Elastic.Elasticsearch.AggregationsDiversifiedSamplerAggregation.ExecutionHint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "map": .map
            case "global_ordinals": .globalOrdinals
            case "bytes_hash": .bytesHash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .map: "map"
        case .globalOrdinals: "global_ordinals"
        case .bytesHash: "bytes_hash"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsDiversifiedSamplerAggregation {
    public enum ExecutionHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case map
        case globalOrdinals
        case bytesHash
        case other(String)
    }
}
