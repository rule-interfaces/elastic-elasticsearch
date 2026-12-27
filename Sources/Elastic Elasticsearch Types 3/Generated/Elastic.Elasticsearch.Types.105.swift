public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlChunkingConfig: Hashable, Sendable, JSON.Coded {
        public var mode: Elastic.Elasticsearch.MlChunkingConfig.Mode
        public var timeSpan: Elastic.Elasticsearch.Duration?

        public init(mode: Elastic.Elasticsearch.MlChunkingConfig.Mode, timeSpan: Elastic.Elasticsearch.Duration? = nil) {
            self.mode = mode
            self.timeSpan = timeSpan
        }
    }
}

extension Elastic.Elasticsearch.MlChunkingConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "manual": .manual
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .manual: "manual"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlChunkingConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case off
        case other(String)
    }
}
