import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslMatchQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslMatchQuery.Full)
        indirect case any(Elastic.Elasticsearch.QueryDslMatchQuery.`Any`)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery.Full.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "AND": .and2
            case "or": .or
            case "OR": .or2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .and2: "AND"
        case .or: "or"
        case .or2: "OR"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery.Full.Query {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery.Full.ZeroTermsQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery.Full {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case and2
        case or
        case or2
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery.Full {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery.Full {
    public enum ZeroTermsQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery.`Any` {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["query"]) { return .full(try Elastic.Elasticsearch.QueryDslMatchQuery.Full.coder.parse(json: json)) }
                if json.isString || json.isNumber || json.isBool { return .any(try Elastic.Elasticsearch.QueryDslMatchQuery.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslMatchQuery.Full.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.QueryDslMatchQuery.`Any`.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.QueryDslMatchQuery.Full.Query
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var analyzer: String?
        public var autoGenerateSynonymsPhraseQuery: Bool?
        public var cutoffFrequency: Double?
        public var fuzziness: Elastic.Elasticsearch.Fuzziness?
        public var fuzzyRewrite: String?
        public var fuzzyTranspositions: Bool?
        public var lenient: Bool?
        public var maxExpansions: Int64?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?
        public var `operator`: Elastic.Elasticsearch.QueryDslMatchQuery.Full.Operator?
        public var prefixLength: Int64?
        public var zeroTermsQuery: Elastic.Elasticsearch.QueryDslMatchQuery.Full.ZeroTermsQuery?

        public init(
            query: Elastic.Elasticsearch.QueryDslMatchQuery.Full.Query,
            boost: Double? = nil,
            name: String? = nil,
            analyzer: String? = nil,
            autoGenerateSynonymsPhraseQuery: Bool? = nil,
            cutoffFrequency: Double? = nil,
            fuzziness: Elastic.Elasticsearch.Fuzziness? = nil,
            fuzzyRewrite: String? = nil,
            fuzzyTranspositions: Bool? = nil,
            lenient: Bool? = nil,
            maxExpansions: Int64? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil,
            operator: Elastic.Elasticsearch.QueryDslMatchQuery.Full.Operator? = nil,
            prefixLength: Int64? = nil,
            zeroTermsQuery: Elastic.Elasticsearch.QueryDslMatchQuery.Full.ZeroTermsQuery? = nil
        ) {
            self.query = query
            self.boost = boost
            self.name = name
            self.analyzer = analyzer
            self.autoGenerateSynonymsPhraseQuery = autoGenerateSynonymsPhraseQuery
            self.cutoffFrequency = cutoffFrequency
            self.fuzziness = fuzziness
            self.fuzzyRewrite = fuzzyRewrite
            self.fuzzyTranspositions = fuzzyTranspositions
            self.lenient = lenient
            self.maxExpansions = maxExpansions
            self.minimumShouldMatch = minimumShouldMatch
            self.`operator` = `operator`
            self.prefixLength = prefixLength
            self.zeroTermsQuery = zeroTermsQuery
        }
    }
}

extension Elastic.Elasticsearch.QueryDslMatchQuery {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
