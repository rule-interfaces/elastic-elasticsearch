public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingSourceField: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var excludes: [String]?
        public var includes: [String]?
        public var mode: Elastic.Elasticsearch.MappingSourceField.Mode?

        public init(enabled: Bool? = nil, excludes: [String]? = nil, includes: [String]? = nil, mode: Elastic.Elasticsearch.MappingSourceField.Mode? = nil) {
            self.enabled = enabled
            self.excludes = excludes
            self.includes = includes
            self.mode = mode
        }
    }
}

extension Elastic.Elasticsearch.MappingSourceField.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "stored": .stored
            case "columnar_stored": .columnarStored
            case "synthetic": .synthetic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .stored: "stored"
        case .columnarStored: "columnar_stored"
        case .synthetic: "synthetic"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingSourceField {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case stored
        case columnarStored
        case synthetic
        case other(String)
    }
}
