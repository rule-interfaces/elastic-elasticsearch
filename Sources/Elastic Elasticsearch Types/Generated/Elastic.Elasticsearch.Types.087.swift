public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingKeywordProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingKeywordProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingKeywordProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingKeywordProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var boost: Double?
        public var eagerGlobalOrdinals: Bool?
        public var index: Bool?
        public var indexOptions: Elastic.Elasticsearch.MappingKeywordProperty.IndexOptions?
        public var script: Elastic.Elasticsearch.Script?
        public var onScriptError: Elastic.Elasticsearch.MappingKeywordProperty.OnScriptError?
        public var normalizer: String?
        public var norms: Bool?
        public var nullValue: String?
        public var similarity: Elastic.Elasticsearch.MappingKeywordProperty.Similarity?
        public var splitQueriesOnWhitespace: Bool?
        public var timeSeriesDimension: Bool?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingKeywordProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingKeywordProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            boost: Double? = nil,
            eagerGlobalOrdinals: Bool? = nil,
            index: Bool? = nil,
            indexOptions: Elastic.Elasticsearch.MappingKeywordProperty.IndexOptions? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            onScriptError: Elastic.Elasticsearch.MappingKeywordProperty.OnScriptError? = nil,
            normalizer: String? = nil,
            norms: Bool? = nil,
            nullValue: String? = nil,
            similarity: Elastic.Elasticsearch.MappingKeywordProperty.Similarity? = nil,
            splitQueriesOnWhitespace: Bool? = nil,
            timeSeriesDimension: Bool? = nil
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
            self.boost = boost
            self.eagerGlobalOrdinals = eagerGlobalOrdinals
            self.index = index
            self.indexOptions = indexOptions
            self.script = script
            self.onScriptError = onScriptError
            self.normalizer = normalizer
            self.norms = norms
            self.nullValue = nullValue
            self.similarity = similarity
            self.splitQueriesOnWhitespace = splitQueriesOnWhitespace
            self.timeSeriesDimension = timeSeriesDimension
            self.type = .keyword
        }

        private init(
            type: Elastic.Elasticsearch.MappingKeywordProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingKeywordProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingKeywordProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            boost: Double?,
            eagerGlobalOrdinals: Bool?,
            index: Bool?,
            indexOptions: Elastic.Elasticsearch.MappingKeywordProperty.IndexOptions?,
            script: Elastic.Elasticsearch.Script?,
            onScriptError: Elastic.Elasticsearch.MappingKeywordProperty.OnScriptError?,
            normalizer: String?,
            norms: Bool?,
            nullValue: String?,
            similarity: Elastic.Elasticsearch.MappingKeywordProperty.Similarity?,
            splitQueriesOnWhitespace: Bool?,
            timeSeriesDimension: Bool?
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
            self.boost = boost
            self.eagerGlobalOrdinals = eagerGlobalOrdinals
            self.index = index
            self.indexOptions = indexOptions
            self.script = script
            self.onScriptError = onScriptError
            self.normalizer = normalizer
            self.norms = norms
            self.nullValue = nullValue
            self.similarity = similarity
            self.splitQueriesOnWhitespace = splitQueriesOnWhitespace
            self.timeSeriesDimension = timeSeriesDimension
        }
    }
}

extension Elastic.Elasticsearch.MappingKeywordProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingKeywordProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingKeywordProperty.IndexOptions {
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

extension Elastic.Elasticsearch.MappingKeywordProperty.OnScriptError {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "continue": .`continue`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .`continue`: "continue"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingKeywordProperty.Similarity {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.MappingKeywordProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingKeywordProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingKeywordProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingKeywordProperty {
    public enum IndexOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case docs
        case freqs
        case positions
        case offsets
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingKeywordProperty {
    public enum OnScriptError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case `continue`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingKeywordProperty {
    public enum Similarity: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingKeywordProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keyword
    }
}
