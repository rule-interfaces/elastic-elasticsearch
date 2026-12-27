import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslMatchPhraseQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslMatchPhraseQuery.Full)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslMatchPhraseQuery.Full.ZeroTermsQuery {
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

extension Elastic.Elasticsearch.QueryDslMatchPhraseQuery.Full {
    public enum ZeroTermsQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslMatchPhraseQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["query"]) { return .full(try Elastic.Elasticsearch.QueryDslMatchPhraseQuery.Full.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslMatchPhraseQuery.Full.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslMatchPhraseQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var analyzer: String?
        public var slop: Int64?
        public var zeroTermsQuery: Elastic.Elasticsearch.QueryDslMatchPhraseQuery.Full.ZeroTermsQuery?

        public init(
            query: String,
            boost: Double? = nil,
            name: String? = nil,
            analyzer: String? = nil,
            slop: Int64? = nil,
            zeroTermsQuery: Elastic.Elasticsearch.QueryDslMatchPhraseQuery.Full.ZeroTermsQuery? = nil
        ) {
            self.query = query
            self.boost = boost
            self.name = name
            self.analyzer = analyzer
            self.slop = slop
            self.zeroTermsQuery = zeroTermsQuery
        }
    }
}
