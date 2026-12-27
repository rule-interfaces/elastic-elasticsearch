import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslMatchBoolPrefixQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery.Full)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery.Full.Operator {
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

extension Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery.Full {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case and2
        case or
        case or2
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["query"]) { return .full(try Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery.Full.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery.Full.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var analyzer: String?
        public var fuzziness: Elastic.Elasticsearch.Fuzziness?
        public var fuzzyRewrite: String?
        public var fuzzyTranspositions: Bool?
        public var maxExpansions: Int64?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?
        public var `operator`: Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery.Full.Operator?
        public var prefixLength: Int64?

        public init(
            query: String,
            boost: Double? = nil,
            name: String? = nil,
            analyzer: String? = nil,
            fuzziness: Elastic.Elasticsearch.Fuzziness? = nil,
            fuzzyRewrite: String? = nil,
            fuzzyTranspositions: Bool? = nil,
            maxExpansions: Int64? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil,
            operator: Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery.Full.Operator? = nil,
            prefixLength: Int64? = nil
        ) {
            self.query = query
            self.boost = boost
            self.name = name
            self.analyzer = analyzer
            self.fuzziness = fuzziness
            self.fuzzyRewrite = fuzzyRewrite
            self.fuzzyTranspositions = fuzzyTranspositions
            self.maxExpansions = maxExpansions
            self.minimumShouldMatch = minimumShouldMatch
            self.`operator` = `operator`
            self.prefixLength = prefixLength
        }
    }
}
