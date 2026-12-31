public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingTokenCountProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingTokenCountProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingTokenCountProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingTokenCountProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var analyzer: String?
        public var boost: Double?
        public var index: Bool?
        public var nullValue: Double?
        public var enablePositionIncrements: Bool?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingTokenCountProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingTokenCountProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            analyzer: String? = nil,
            boost: Double? = nil,
            index: Bool? = nil,
            nullValue: Double? = nil,
            enablePositionIncrements: Bool? = nil
        ) {
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.copyTo = copyTo
            self.store = store
            self.docValues = docValues
            self.analyzer = analyzer
            self.boost = boost
            self.index = index
            self.nullValue = nullValue
            self.enablePositionIncrements = enablePositionIncrements
            self.type = .tokenCount
        }

        private init(
            type: Elastic.Elasticsearch.MappingTokenCountProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingTokenCountProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingTokenCountProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            analyzer: String?,
            boost: Double?,
            index: Bool?,
            nullValue: Double?,
            enablePositionIncrements: Bool?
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
            self.docValues = docValues
            self.analyzer = analyzer
            self.boost = boost
            self.index = index
            self.nullValue = nullValue
            self.enablePositionIncrements = enablePositionIncrements
        }
    }
}

extension Elastic.Elasticsearch.MappingTokenCountProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingTokenCountProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingTokenCountProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingTokenCountProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingTokenCountProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingTokenCountProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenCount = "token_count"
    }
}
