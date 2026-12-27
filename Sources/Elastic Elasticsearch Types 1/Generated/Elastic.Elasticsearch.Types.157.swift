public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesMappingLimitSettingsSourceFields: Hashable, Sendable, JSON.Coded {
        public var mode: Elastic.Elasticsearch.IndicesMappingLimitSettingsSourceFields.Mode

        public init(mode: Elastic.Elasticsearch.IndicesMappingLimitSettingsSourceFields.Mode) {
            self.mode = mode
        }
    }
}

extension Elastic.Elasticsearch.IndicesMappingLimitSettingsSourceFields.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "stored": .stored
            case "synthetic": .synthetic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .stored: "stored"
        case .synthetic: "synthetic"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesMappingLimitSettingsSourceFields {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case stored
        case synthetic
        case other(String)
    }
}
