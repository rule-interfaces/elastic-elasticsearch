import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigrationDeprecationsDeprecation: Hashable, Sendable, JSON.Coded {
        public var level: Elastic.Elasticsearch.MigrationDeprecationsDeprecation.Level
        public var message: String
        public var url: String
        public var resolveDuringRollingUpgrade: Bool
        public var details: String?
        @Named("_meta")
        public var meta: [String: JSON]?

        public init(
            level: Elastic.Elasticsearch.MigrationDeprecationsDeprecation.Level,
            message: String,
            url: String,
            resolveDuringRollingUpgrade: Bool,
            details: String? = nil,
            meta: [String: JSON]? = nil
        ) {
            self.level = level
            self.message = message
            self.url = url
            self.resolveDuringRollingUpgrade = resolveDuringRollingUpgrade
            self.details = details
            self.meta = meta
        }
    }
}

extension Elastic.Elasticsearch.MigrationDeprecationsDeprecation.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "info": .info
            case "warning": .warning
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .info: "info"
        case .warning: "warning"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MigrationDeprecationsDeprecation {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case info
        case warning
        case critical
        case other(String)
    }
}
