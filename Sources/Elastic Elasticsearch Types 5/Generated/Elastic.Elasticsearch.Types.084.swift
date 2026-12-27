import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslNestedQuery: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var ignoreUnmapped: Bool?
        public var innerHits: Elastic.Elasticsearch.SearchInnerHits?
        public var scoreMode: Elastic.Elasticsearch.QueryDslNestedQuery.ScoreMode?

        public init(
            path: String,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            boost: Double? = nil,
            name: String? = nil,
            ignoreUnmapped: Bool? = nil,
            innerHits: Elastic.Elasticsearch.SearchInnerHits? = nil,
            scoreMode: Elastic.Elasticsearch.QueryDslNestedQuery.ScoreMode? = nil
        ) {
            self.path = path
            self.query = query
            self.boost = boost
            self.name = name
            self.ignoreUnmapped = ignoreUnmapped
            self.innerHits = innerHits
            self.scoreMode = scoreMode
        }
    }
}

extension Elastic.Elasticsearch.QueryDslNestedQuery.ScoreMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "avg": .avg
            case "sum": .sum
            case "max": .max
            case "min": .min
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .avg: "avg"
        case .sum: "sum"
        case .max: "max"
        case .min: "min"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslNestedQuery {
    public enum ScoreMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case avg
        case sum
        case max
        case min
        case other(String)
    }
}
