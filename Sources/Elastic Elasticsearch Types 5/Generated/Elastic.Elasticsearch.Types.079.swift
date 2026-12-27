import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslFunctionScoreQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full)
        indirect case list([Elastic.Elasticsearch.QueryDslFunctionScoreContainer])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full.BoostMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "multiply": .multiply
            case "replace": .replace
            case "sum": .sum
            case "avg": .avg
            case "max": .max
            case "min": .min
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .multiply: "multiply"
        case .replace: "replace"
        case .sum: "sum"
        case .avg: "avg"
        case .max: "max"
        case .min: "min"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full.ScoreMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "multiply": .multiply
            case "sum": .sum
            case "avg": .avg
            case "first": .first
            case "max": .max
            case "min": .min
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .multiply: "multiply"
        case .sum: "sum"
        case .avg: "avg"
        case .first: "first"
        case .max: "max"
        case .min: "min"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full {
    public enum BoostMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case multiply
        case replace
        case sum
        case avg
        case max
        case min
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full {
    public enum ScoreMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case multiply
        case sum
        case avg
        case first
        case max
        case min
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslFunctionScoreQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .full(try Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslFunctionScoreContainer.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslFunctionScoreContainer.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslFunctionScoreQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var boostMode: Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full.BoostMode?
        public var functions: [Elastic.Elasticsearch.QueryDslFunctionScoreContainer]?
        public var maxBoost: Double?
        public var minScore: Double?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var scoreMode: Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full.ScoreMode?

        public init(
            boost: Double? = nil,
            name: String? = nil,
            boostMode: Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full.BoostMode? = nil,
            functions: [Elastic.Elasticsearch.QueryDslFunctionScoreContainer]? = nil,
            maxBoost: Double? = nil,
            minScore: Double? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            scoreMode: Elastic.Elasticsearch.QueryDslFunctionScoreQuery.Full.ScoreMode? = nil
        ) {
            self.boost = boost
            self.name = name
            self.boostMode = boostMode
            self.functions = functions
            self.maxBoost = maxBoost
            self.minScore = minScore
            self.query = query
            self.scoreMode = scoreMode
        }
    }
}
