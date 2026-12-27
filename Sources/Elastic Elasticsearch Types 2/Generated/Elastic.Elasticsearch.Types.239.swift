import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslLongNumberRangeQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var relation: Elastic.Elasticsearch.QueryDslLongNumberRangeQuery.Relation?
        public var gt: Double?
        public var gte: Double?
        public var lt: Double?
        public var lte: Double?

        public init(
            boost: Double? = nil,
            name: String? = nil,
            relation: Elastic.Elasticsearch.QueryDslLongNumberRangeQuery.Relation? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            lt: Double? = nil,
            lte: Double? = nil
        ) {
            self.boost = boost
            self.name = name
            self.relation = relation
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
        }
    }
}

extension Elastic.Elasticsearch.QueryDslLongNumberRangeQuery.Relation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "within": .within
            case "contains": .contains
            case "intersects": .intersects
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .within: "within"
        case .contains: "contains"
        case .intersects: "intersects"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslLongNumberRangeQuery {
    public enum Relation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case within
        case contains
        case intersects
        case other(String)
    }
}
