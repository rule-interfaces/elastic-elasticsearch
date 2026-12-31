public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingRankVectorProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingRankVectorProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingRankVectorProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingRankVectorProperty.SyntheticSourceKeep?
        public var elementType: Elastic.Elasticsearch.MappingRankVectorProperty.ElementType?
        public var dims: Int64?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingRankVectorProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingRankVectorProperty.SyntheticSourceKeep? = nil,
            elementType: Elastic.Elasticsearch.MappingRankVectorProperty.ElementType? = nil,
            dims: Int64? = nil
        ) {
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.elementType = elementType
            self.dims = dims
            self.type = .rankVectors
        }

        private init(
            type: Elastic.Elasticsearch.MappingRankVectorProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingRankVectorProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingRankVectorProperty.SyntheticSourceKeep?,
            elementType: Elastic.Elasticsearch.MappingRankVectorProperty.ElementType?,
            dims: Int64?
        ) {
            self.type = type
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.elementType = elementType
            self.dims = dims
        }
    }
}

extension Elastic.Elasticsearch.MappingRankVectorProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingRankVectorProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingRankVectorProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingRankVectorProperty.ElementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "byte": .byte
            case "float": .float
            case "bit": .bit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .byte: "byte"
        case .float: "float"
        case .bit: "bit"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingRankVectorProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingRankVectorProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingRankVectorProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rankVectors = "rank_vectors"
    }
}

extension Elastic.Elasticsearch.MappingRankVectorProperty {
    public enum ElementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case byte
        case float
        case bit
        case other(String)
    }
}
