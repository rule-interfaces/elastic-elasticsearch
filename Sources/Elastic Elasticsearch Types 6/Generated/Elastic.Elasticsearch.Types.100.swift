public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingFlattenedProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingFlattenedProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingFlattenedProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingFlattenedProperty.SyntheticSourceKeep?
        public var boost: Double?
        public var depthLimit: Int64?
        public var docValues: Bool?
        public var eagerGlobalOrdinals: Bool?
        public var index: Bool?
        public var indexOptions: Elastic.Elasticsearch.MappingFlattenedProperty.IndexOptions?
        public var nullValue: String?
        public var preserveLeafArrays: Elastic.Elasticsearch.MappingFlattenedProperty.PreserveLeafArrays?
        public var similarity: String?
        public var splitQueriesOnWhitespace: Bool?
        public var timeSeriesDimensions: [String]?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingFlattenedProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingFlattenedProperty.SyntheticSourceKeep? = nil,
            boost: Double? = nil,
            depthLimit: Int64? = nil,
            docValues: Bool? = nil,
            eagerGlobalOrdinals: Bool? = nil,
            index: Bool? = nil,
            indexOptions: Elastic.Elasticsearch.MappingFlattenedProperty.IndexOptions? = nil,
            nullValue: String? = nil,
            preserveLeafArrays: Elastic.Elasticsearch.MappingFlattenedProperty.PreserveLeafArrays? = nil,
            similarity: String? = nil,
            splitQueriesOnWhitespace: Bool? = nil,
            timeSeriesDimensions: [String]? = nil
        ) {
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.boost = boost
            self.depthLimit = depthLimit
            self.docValues = docValues
            self.eagerGlobalOrdinals = eagerGlobalOrdinals
            self.index = index
            self.indexOptions = indexOptions
            self.nullValue = nullValue
            self.preserveLeafArrays = preserveLeafArrays
            self.similarity = similarity
            self.splitQueriesOnWhitespace = splitQueriesOnWhitespace
            self.timeSeriesDimensions = timeSeriesDimensions
            self.type = .flattened
        }

        private init(
            type: Elastic.Elasticsearch.MappingFlattenedProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingFlattenedProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingFlattenedProperty.SyntheticSourceKeep?,
            boost: Double?,
            depthLimit: Int64?,
            docValues: Bool?,
            eagerGlobalOrdinals: Bool?,
            index: Bool?,
            indexOptions: Elastic.Elasticsearch.MappingFlattenedProperty.IndexOptions?,
            nullValue: String?,
            preserveLeafArrays: Elastic.Elasticsearch.MappingFlattenedProperty.PreserveLeafArrays?,
            similarity: String?,
            splitQueriesOnWhitespace: Bool?,
            timeSeriesDimensions: [String]?
        ) {
            self.type = type
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.boost = boost
            self.depthLimit = depthLimit
            self.docValues = docValues
            self.eagerGlobalOrdinals = eagerGlobalOrdinals
            self.index = index
            self.indexOptions = indexOptions
            self.nullValue = nullValue
            self.preserveLeafArrays = preserveLeafArrays
            self.similarity = similarity
            self.splitQueriesOnWhitespace = splitQueriesOnWhitespace
            self.timeSeriesDimensions = timeSeriesDimensions
        }
    }
}

extension Elastic.Elasticsearch.MappingFlattenedProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingFlattenedProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingFlattenedProperty.IndexOptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "docs": .docs
            case "freqs": .freqs
            case "positions": .positions
            case "offsets": .offsets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .docs: "docs"
        case .freqs: "freqs"
        case .positions: "positions"
        case .offsets: "offsets"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingFlattenedProperty.PreserveLeafArrays {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lossy": .lossy
            case "exact": .exact
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lossy: "lossy"
        case .exact: "exact"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingFlattenedProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingFlattenedProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingFlattenedProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingFlattenedProperty {
    public enum IndexOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case docs
        case freqs
        case positions
        case offsets
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingFlattenedProperty {
    public enum PreserveLeafArrays: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lossy
        case exact
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingFlattenedProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flattened
    }
}
