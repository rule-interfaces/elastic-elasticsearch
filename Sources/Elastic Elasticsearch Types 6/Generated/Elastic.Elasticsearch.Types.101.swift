public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingNestedProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingNestedProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingNestedProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingNestedProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var enabled: Bool?
        public var includeInParent: Bool?
        public var includeInRoot: Bool?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingNestedProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingNestedProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            enabled: Bool? = nil,
            includeInParent: Bool? = nil,
            includeInRoot: Bool? = nil
        ) {
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.copyTo = copyTo
            self.store = store
            self.enabled = enabled
            self.includeInParent = includeInParent
            self.includeInRoot = includeInRoot
            self.type = .nested
        }

        private init(
            type: Elastic.Elasticsearch.MappingNestedProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingNestedProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingNestedProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            enabled: Bool?,
            includeInParent: Bool?,
            includeInRoot: Bool?
        ) {
            self.type = type
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.copyTo = copyTo
            self.store = store
            self.enabled = enabled
            self.includeInParent = includeInParent
            self.includeInRoot = includeInRoot
        }
    }
}

extension Elastic.Elasticsearch.MappingNestedProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingNestedProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingNestedProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingNestedProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingNestedProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingNestedProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nested
    }
}
