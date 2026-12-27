import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslUntypedRangeQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var relation: Elastic.Elasticsearch.QueryDslUntypedRangeQuery.Relation?
        public var gt: JSON?
        public var gte: JSON?
        public var lt: JSON?
        public var lte: JSON?
        public var format: String?
        public var timeZone: String?

        public init(
            boost: Double? = nil,
            name: String? = nil,
            relation: Elastic.Elasticsearch.QueryDslUntypedRangeQuery.Relation? = nil,
            gt: JSON? = nil,
            gte: JSON? = nil,
            lt: JSON? = nil,
            lte: JSON? = nil,
            format: String? = nil,
            timeZone: String? = nil
        ) {
            self.boost = boost
            self.name = name
            self.relation = relation
            self.gt = gt
            self.gte = gte
            self.lt = lt
            self.lte = lte
            self.format = format
            self.timeZone = timeZone
        }
    }
}

extension Elastic.Elasticsearch.QueryDslUntypedRangeQuery.Relation {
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

extension Elastic.Elasticsearch.QueryDslUntypedRangeQuery {
    public enum Relation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case within
        case contains
        case intersects
        case other(String)
    }
}
