public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTotalHits: Hashable, Sendable, JSON.Coded {
        public var relation: Elastic.Elasticsearch.SearchTotalHits.Relation
        public var value: Int64

        public init(relation: Elastic.Elasticsearch.SearchTotalHits.Relation, value: Int64) {
            self.relation = relation
            self.value = value
        }
    }
}

extension Elastic.Elasticsearch.SearchTotalHits.Relation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "gte": .gte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .gte: "gte"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchTotalHits {
    public enum Relation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case gte
        case other(String)
    }
}
