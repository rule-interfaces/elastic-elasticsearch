import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslCommonTermsQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full.HighFreqOperator {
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

extension Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full.LowFreqOperator {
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

extension Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full {
    public enum HighFreqOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case and2
        case or
        case or2
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full {
    public enum LowFreqOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case and2
        case or
        case or2
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslCommonTermsQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["query"]) { return .full(try Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslCommonTermsQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var analyzer: String?
        public var cutoffFrequency: Double?
        public var highFreqOperator: Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full.HighFreqOperator?
        public var lowFreqOperator: Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full.LowFreqOperator?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?

        public init(
            query: String,
            boost: Double? = nil,
            name: String? = nil,
            analyzer: String? = nil,
            cutoffFrequency: Double? = nil,
            highFreqOperator: Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full.HighFreqOperator? = nil,
            lowFreqOperator: Elastic.Elasticsearch.QueryDslCommonTermsQuery.Full.LowFreqOperator? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil
        ) {
            self.query = query
            self.boost = boost
            self.name = name
            self.analyzer = analyzer
            self.cutoffFrequency = cutoffFrequency
            self.highFreqOperator = highFreqOperator
            self.lowFreqOperator = lowFreqOperator
            self.minimumShouldMatch = minimumShouldMatch
        }
    }
}
