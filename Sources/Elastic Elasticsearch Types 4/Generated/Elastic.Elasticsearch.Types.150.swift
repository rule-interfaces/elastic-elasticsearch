public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamLifecycle: Hashable, Sendable, JSON.Coded {
        public var dataRetention: String?
        public var effectiveRetention: String?
        public var retentionDeterminedBy: Elastic.Elasticsearch.IndicesDataStreamLifecycle.RetentionDeterminedBy?
        public var downsampling: [Elastic.Elasticsearch.IndicesDownsamplingRound]?
        public var downsamplingMethod: Elastic.Elasticsearch.IndicesDataStreamLifecycle.DownsamplingMethod?
        public var enabled: Bool?
        public var frozenAfter: String?

        public init(
            dataRetention: String? = nil,
            effectiveRetention: String? = nil,
            retentionDeterminedBy: Elastic.Elasticsearch.IndicesDataStreamLifecycle.RetentionDeterminedBy? = nil,
            downsampling: [Elastic.Elasticsearch.IndicesDownsamplingRound]? = nil,
            downsamplingMethod: Elastic.Elasticsearch.IndicesDataStreamLifecycle.DownsamplingMethod? = nil,
            enabled: Bool? = nil,
            frozenAfter: String? = nil
        ) {
            self.dataRetention = dataRetention
            self.effectiveRetention = effectiveRetention
            self.retentionDeterminedBy = retentionDeterminedBy
            self.downsampling = downsampling
            self.downsamplingMethod = downsamplingMethod
            self.enabled = enabled
            self.frozenAfter = frozenAfter
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamLifecycle.RetentionDeterminedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "data_stream_configuration": .dataStreamConfiguration
            case "default_global_retention": .defaultGlobalRetention
            case "max_global_retention": .maxGlobalRetention
            case "default_failures_retention": .defaultFailuresRetention
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataStreamConfiguration: "data_stream_configuration"
        case .defaultGlobalRetention: "default_global_retention"
        case .maxGlobalRetention: "max_global_retention"
        case .defaultFailuresRetention: "default_failures_retention"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamLifecycle.DownsamplingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aggregate": .aggregate
            case "last_value": .lastValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aggregate: "aggregate"
        case .lastValue: "last_value"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamLifecycle {
    public enum RetentionDeterminedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataStreamConfiguration
        case defaultGlobalRetention
        case maxGlobalRetention
        case defaultFailuresRetention
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamLifecycle {
    public enum DownsamplingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggregate
        case lastValue
        case other(String)
    }
}
