public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRescoreQuery: Hashable, Sendable, JSON.Coded {
        public var rescoreQuery: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var queryWeight: Double?
        public var rescoreQueryWeight: Double?
        public var scoreMode: Elastic.Elasticsearch.SearchRescoreQuery.ScoreMode?

        public init(
            rescoreQuery: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            queryWeight: Double? = nil,
            rescoreQueryWeight: Double? = nil,
            scoreMode: Elastic.Elasticsearch.SearchRescoreQuery.ScoreMode? = nil
        ) {
            self.rescoreQuery = rescoreQuery
            self.queryWeight = queryWeight
            self.rescoreQueryWeight = rescoreQueryWeight
            self.scoreMode = scoreMode
        }
    }
}

extension Elastic.Elasticsearch.SearchRescoreQuery.ScoreMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "max": .max
            case "min": .min
            case "multiply": .multiply
            case "total": .total
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .max: "max"
        case .min: "min"
        case .multiply: "multiply"
        case .total: "total"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchRescoreQuery {
    public enum ScoreMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case max
        case min
        case multiply
        case total
        case other(String)
    }
}
