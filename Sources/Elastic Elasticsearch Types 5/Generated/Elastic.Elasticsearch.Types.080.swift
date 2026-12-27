import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslHasChildQuery: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var type: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var ignoreUnmapped: Bool?
        public var innerHits: Elastic.Elasticsearch.SearchInnerHits?
        public var maxChildren: Int64?
        public var minChildren: Int64?
        public var scoreMode: Elastic.Elasticsearch.QueryDslHasChildQuery.ScoreMode?

        public init(
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            type: String,
            boost: Double? = nil,
            name: String? = nil,
            ignoreUnmapped: Bool? = nil,
            innerHits: Elastic.Elasticsearch.SearchInnerHits? = nil,
            maxChildren: Int64? = nil,
            minChildren: Int64? = nil,
            scoreMode: Elastic.Elasticsearch.QueryDslHasChildQuery.ScoreMode? = nil
        ) {
            self.query = query
            self.type = type
            self.boost = boost
            self.name = name
            self.ignoreUnmapped = ignoreUnmapped
            self.innerHits = innerHits
            self.maxChildren = maxChildren
            self.minChildren = minChildren
            self.scoreMode = scoreMode
        }
    }
}

extension Elastic.Elasticsearch.QueryDslHasChildQuery.ScoreMode {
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

extension Elastic.Elasticsearch.QueryDslHasChildQuery {
    public enum ScoreMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case avg
        case sum
        case max
        case min
        case other(String)
    }
}
